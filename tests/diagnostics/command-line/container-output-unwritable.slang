// container-output-unwritable.slang

// slangc used to exit 0 without any diagnostic when a container output (.slang-module, .zip)
// couldn't be written because its output directory didn't exist. The write failure must be
// reported with E00004 and the output path, in both the full-compile and the -skip-codegen
// paths, like an ordinary target output.

//DIAGNOSTIC_TEST:SIMPLE(filecheck=CHECK1):-o missing-dir/container-output-unwritable.slang-module

//DIAGNOSTIC_TEST:SIMPLE(filecheck=CHECK2):-skip-codegen -o missing-dir/container-output-unwritable.slang-module

//DIAGNOSTIC_TEST:SIMPLE(filecheck=CHECK3):-target spirv -entry main -stage fragment -o missing-dir/container-output-unwritable.zip

float4 main() : SV_Target
{
    return float4(0.0);
}

//CHECK1: error[E00004]
//CHECK1-SAME: cannot write output file 'missing-dir/container-output-unwritable.slang-module'
//CHECK2: error[E00004]
//CHECK2-SAME: cannot write output file 'missing-dir/container-output-unwritable.slang-module'
//CHECK3: error[E00004]
//CHECK3-SAME: cannot write output file 'missing-dir/container-output-unwritable.zip'
