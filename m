From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.spirv-tools doesn't compile
Date: Mon, 09 Nov 2020 10:19:16 +0000
Message-ID: <103197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103197
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Should be fixed when the plan in https://github.com/KhronosGroup/SPIRV-Tools/issues/3626#issuecomment-707178378 is implemented (not build shared libs when BUILD_SHARED_LIBS=OFF).

`nix-build nb -A pkgsStatic.spirv-tools`
```
❯ nb -A pkgsStatic.spirv-tools
these derivations will be built:
  /nix/store/nawjcsi75v3a73divaqy3vbx6fln3s8f-spirv-tools-2020-11-05-x86_64-unknown-linux-musl.drv
building '/nix/store/nawjcsi75v3a73divaqy3vbx6fln3s8f-spirv-tools-2020-11-05-x86_64-unknown-linux-musl.drv'...
unpacking sources
unpacking source archive /nix/store/fdfl4mndqch29sgdbqfk6cdy4n67mb0m-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/wbvr2dmf463j6iylig2g4hcwikzx81dm-spirv-tools-2020-11-05-x86_64-unknown-linux-musl/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/wbvr2dmf463j6iylig2g4hcwikzx81dm-spirv-tools-2020-11-05-x86_64-unknown-linux-musl/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/wbvr2dmf463j6iylig2g4hcwikzx81dm-spirv-tools-2020-11-05-x86_64-unknown-linux-musl/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/wbvr2dmf463j6iylig2g4hcwikzx81dm-spirv-tools-2020-11-05-x86_64-unknown-linux-musl/share/doc/spirv-tools -DCMAKE_INSTALL_INFODIR=/nix/store/wbvr2dmf463j6iylig2g4hcwikzx81dm-spirv-tools-2020-11-05-x86_64-unknown-linux-musl/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/wbvr2dmf463j6iylig2g4hcwikzx81dm-spirv-tools-2020-11-05-x86_64-unknown-linux-musl/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/wbvr2dmf463j6iylig2g4hcwikzx81dm-spirv-tools-2020-11-05-x86_64-unknown-linux-musl/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/wbvr2dmf463j6iylig2g4hcwikzx81dm-spirv-tools-2020-11-05-x86_64-unknown-linux-musl/include -DCMAKE_INSTALL_SBINDIR=/nix/store/wbvr2dmf463j6iylig2g4hcwikzx81dm-spirv-tools-2020-11-05-x86_64-unknown-linux-musl/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/wbvr2dmf463j6iylig2g4hcwikzx81dm-spirv-tools-2020-11-05-x86_64-unknown-linux-musl/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/wbvr2dmf463j6iylig2g4hcwikzx81dm-spirv-tools-2020-11-05-x86_64-unknown-linux-musl/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_OSX_ARCHITECTURES=x86_64 -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-strip -DCMAKE_RANLIB=/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ranlib -DCMAKE_AR=/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ar -DCMAKE_C_COMPILER=x86_64-unknown-linux-musl-gcc -DCMAKE_CXX_COMPILER=x86_64-unknown-linux-musl-g++ -DCMAKE_INSTALL_PREFIX=/nix/store/wbvr2dmf463j6iylig2g4hcwikzx81dm-spirv-tools-2020-11-05-x86_64-unknown-linux-musl -DSPIRV-Headers_SOURCE_DIR=/nix/store/iwll8001sfjgsj8xhnlzbb1vx0sianb7-source -DBUILD_SHARED_LIBS=0 -DBUILD_SHARED_LIBS:BOOL=OFF -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_SYSTEM_PROCESSOR=x86_64 -DCMAKE_HOST_SYSTEM_NAME=Linux -DCMAKE_HOST_SYSTEM_PROCESSOR=x86_64
-- The C compiler identification is GNU 9.3.0
-- The CXX compiler identification is GNU 9.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/vailsx8sydsgvjsd97i0hh8yb9x2m2vz-x86_64-unknown-linux-musl-stage-final-gcc-debug-wrapper-9.3.0/bin/x86_64-unknown-linux-musl-gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/vailsx8sydsgvjsd97i0hh8yb9x2m2vz-x86_64-unknown-linux-musl-stage-final-gcc-debug-wrapper-9.3.0/bin/x86_64-unknown-linux-musl-g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PythonInterp: /nix/store/gvkhgh813chlsvdsnxgwhv72xns08xcp-python3-3.8.6/bin/python3 (found suitable version "3.8.6", minimum required is "3")
-- Did not find googletest, tests will not be built. To enable tests place googletest in '<spirv-dir>/external/googletest'.
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY


-- Build files have been written to: /build/source/build
building
build flags: -j16 -l16 SHELL=/nix/store/qdp56fi357fgxxnkjrwx1g67hrk775im-bash-4.4-p23/bin/bash
Scanning dependencies of target core_tables
Scanning dependencies of target spirv-tools-shared-pkg-config
Scanning dependencies of target spirv-tools-header-DebugInfo
Scanning dependencies of target spirv-tools-header-OpenCLDebugInfo100
Scanning dependencies of target spirv-tools-pkg-config
Scanning dependencies of target spv-tools-spv-amd-sevp
Scanning dependencies of target spv-tools-cldi100
Scanning dependencies of target spv-tools-spv-amd-gs
Scanning dependencies of target spv-tools-clspvreflection
Scanning dependencies of target spv-tools-spv-amd-stm
Scanning dependencies of target spv-tools-spv-amd-sb
Scanning dependencies of target spv-tools-debuginfo
Scanning dependencies of target enum_string_mapping
[  0%] Generate info tables for SPIR-V vunified1 core instructions and operands.
[  1%] Generate language specific header for DebugInfo.
[  1%] Generate language specific header for OpenCLDebugInfo100.
[  2%] Generate extended instruction tables for spv-amd-gcn-shader.
[  2%] Generate extended instruction tables for spv-amd-shader-explicit-vertex-parameter.
[  2%] Generate tables based on the SPIR-V XML registry.
[  2%] Generate extended instruction tables for nonsemantic.clspvreflection.
[  3%] Generate extended instruction tables for opencl.debuginfo.100.
[  3%] Generate extended instruction tables for debuginfo.
[  3%] Built target spirv-tools-shared-pkg-config
[  4%] Generate extended instruction tables for spv-amd-shader-trinary-minmax.
[  4%] Generate extended instruction tables for spv-amd-shader-ballot.
[  5%] Generate enum-string mapping for SPIR-V vunified1.
[  5%] Built target spirv-tools-pkg-config
[  5%] Built target spv-tools-spv-amd-gs
[  5%] Built target spv-tools-spv-amd-sevp
[  5%] Built target spirv-tools-header-OpenCLDebugInfo100
[  5%] Built target spv-tools-clspvreflection
[  5%] Built target spirv-tools-header-DebugInfo
[  5%] Built target spv-tools-cldi100
[  5%] Built target spv-tools-debuginfo
[  5%] Built target spv-tools-spv-amd-stm
[  5%] Built target spv-tools-spv-amd-sb
Scanning dependencies of target extinst_tables
[  5%] Generate info tables for OpenCL extended instructions and operands vunified1.
[  5%] Built target enum_string_mappingA clear and concise description of what the bug is.
[  5%] Generate info tables for GLSL extended instructions and operands vunified1.
[  5%] Built target core_tables
[  5%] Built target extinst_tables
[  6%] Update build-version.inc in the SPIRV-Tools build directory (if necessary).
[  6%] Update build-version.inc in the SPIRV-Tools build directory (if necessary).
Scanning dependencies of target SPIRV-Tools-shared
Scanning dependencies of target SPIRV-Tools-static
[  7%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/util/string_utils.cpp.o
[  7%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/util/parse_number.cpp.o
[  7%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/util/bit_vector.cpp.o
[  7%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/util/bit_vector.cpp.o
[  7%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/util/parse_number.cpp.o
[  7%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/binary.cpp.o
[  7%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/assembly_grammar.cpp.o
[  7%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/util/string_utils.cpp.o
[  8%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/assembly_grammar.cpp.o
[  8%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/binary.cpp.o
[  9%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/diagnostic.cpp.o
[  9%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/disassemble.cpp.o
[  9%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/diagnostic.cpp.o
[  9%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/enum_string_mapping.cpp.o
[ 10%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/disassemble.cpp.o
[ 10%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/enum_string_mapping.cpp.o
[ 11%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/ext_inst.cpp.o
[ 11%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/extensions.cpp.o
[ 11%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/libspirv.cpp.o
[ 11%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/ext_inst.cpp.o
[ 12%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/extensions.cpp.o
[ 13%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/name_mapper.cpp.o
[ 13%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/libspirv.cpp.o
[ 13%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/opcode.cpp.o
[ 13%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/name_mapper.cpp.o
[ 14%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/opcode.cpp.o
[ 14%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/operand.cpp.o
[ 14%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/operand.cpp.o
[ 15%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/parsed_operand.cpp.o
[ 15%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/print.cpp.o
[ 15%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/software_version.cpp.o
[ 16%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/spirv_endian.cpp.o
[ 16%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/parsed_operand.cpp.o
[ 17%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/print.cpp.o
[ 17%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/spirv_fuzzer_options.cpp.o
[ 17%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/spirv_optimizer_options.cpp.o
[ 18%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/spirv_reducer_options.cpp.o
[ 18%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/software_version.cpp.o
[ 18%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/spirv_target_env.cpp.o
[ 18%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/spirv_validator_options.cpp.o
[ 19%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/table.cpp.o
[ 19%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/text.cpp.o
[ 19%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/spirv_endian.cpp.o
[ 20%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/spirv_fuzzer_options.cpp.o
[ 20%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/spirv_optimizer_options.cpp.o
[ 21%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate.cpp.o
[ 21%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/text_handler.cpp.o
[ 21%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_adjacency.cpp.o
[ 21%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_annotation.cpp.o
[ 21%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/spirv_reducer_options.cpp.o
[ 22%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/spirv_target_env.cpp.o
[ 23%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_arithmetics.cpp.o
[ 23%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/spirv_validator_options.cpp.o
[ 23%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_atomics.cpp.o
[ 23%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/table.cpp.o
[ 24%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/text.cpp.o
[ 24%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/text_handler.cpp.o
[ 24%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_barriers.cpp.o
[ 24%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate.cpp.o
[ 25%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_adjacency.cpp.o
[ 25%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_annotation.cpp.o
[ 25%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_arithmetics.cpp.o
[ 26%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_bitwise.cpp.o
[ 27%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_atomics.cpp.o
[ 27%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_builtins.cpp.o
[ 27%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_capability.cpp.o
[ 27%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_cfg.cpp.o
[ 27%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_barriers.cpp.o
[ 28%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_composites.cpp.o
[ 28%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_constants.cpp.o
[ 28%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_bitwise.cpp.o
[ 29%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_builtins.cpp.o
[ 29%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_conversion.cpp.o
[ 29%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_capability.cpp.o
[ 30%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_debug.cpp.o
[ 30%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_composites.cpp.o
[ 30%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_cfg.cpp.o
[ 31%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_constants.cpp.o
[ 31%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_decorations.cpp.o
[ 31%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_conversion.cpp.o
[ 31%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_debug.cpp.o
[ 31%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_derivatives.cpp.o
[ 32%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_extensions.cpp.o
[ 33%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_decorations.cpp.o
[ 33%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_derivatives.cpp.o
[ 33%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_execution_limitations.cpp.o
[ 33%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_function.cpp.o
[ 33%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_extensions.cpp.o
[ 34%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_execution_limitations.cpp.o
[ 34%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_function.cpp.o
[ 34%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_id.cpp.o
[ 35%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_id.cpp.o
[ 36%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_image.cpp.o
[ 36%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_image.cpp.o
[ 36%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_interfaces.cpp.o
[ 36%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_interfaces.cpp.o
[ 36%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_instruction.cpp.o
[ 37%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_instruction.cpp.o
[ 38%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_layout.cpp.o
[ 38%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_literals.cpp.o
[ 38%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_logicals.cpp.o
[ 38%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_layout.cpp.o
[ 39%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_memory.cpp.o
[ 39%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_literals.cpp.o
[ 39%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_memory_semantics.cpp.o
[ 39%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_misc.cpp.o
[ 40%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_logicals.cpp.o
[ 41%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_mode_setting.cpp.o
[ 41%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_non_uniform.cpp.o
[ 42%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_scopes.cpp.o
[ 42%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_primitives.cpp.o
[ 42%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_small_type_uses.cpp.o
[ 42%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validate_type.cpp.o
[ 42%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_memory.cpp.o
[ 43%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/basic_block.cpp.o
[ 43%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/construct.cpp.o
[ 43%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_memory_semantics.cpp.o
[ 43%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/function.cpp.o
[ 44%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/instruction.cpp.o
[ 44%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/val/validation_state.cpp.o
[ 44%] Building CXX object source/CMakeFiles/SPIRV-Tools-shared.dir/util/timer.cpp.o
[ 45%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_misc.cpp.o
[ 45%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_mode_setting.cpp.o
[ 45%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_non_uniform.cpp.o
[ 46%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_primitives.cpp.o
[ 46%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_scopes.cpp.o
[ 46%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_small_type_uses.cpp.o
[ 46%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/basic_block.cpp.o
[ 47%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validate_type.cpp.o
[ 47%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/construct.cpp.o
[ 48%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/function.cpp.o
[ 48%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/instruction.cpp.o
[ 48%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/val/validation_state.cpp.o
[ 49%] Building CXX object source/CMakeFiles/SPIRV-Tools-static.dir/util/timer.cpp.o
[ 50%] Linking CXX shared library libSPIRV-Tools-shared.so
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/m6lh77b8wvaldbir2vwzfckrn7gwibx2-x86_64-unknown-linux-musl-stage-final-gcc-debug-9.3.0/lib/gcc/x86_64-unknown-linux-musl/9.3.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/m6lh77b8wvaldbir2vwzfckrn7gwibx2-x86_64-unknown-linux-musl-stage-final-gcc-debug-9.3.0/lib/gcc/x86_64-unknown-linux-musl/9.3.0/crtend.o: relocation R_X86_64_32 against `.ctors' can not be used when making a shared object; recompile with -fPIC
/nix/store/gz6ialhn1hv1ripmkbda7ar6gjb2mksy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: final link failed: nonrepresentable section on output
collect2: error: ld returned 1 exit status
make[2]: *** [source/CMakeFiles/SPIRV-Tools-shared.dir/build.make:1100: source/libSPIRV-Tools-shared.so] Error 1
make[1]: *** [CMakeFiles/Makefile2:657: source/CMakeFiles/SPIRV-Tools-shared.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 50%] Linking CXX static library libSPIRV-Tools.a
[ 50%] Built target SPIRV-Tools-static
make: *** [Makefile:160: all] Error 2
builder for '/nix/store/nawjcsi75v3a73divaqy3vbx6fln3s8f-spirv-tools-2020-11-05-x86_64-unknown-linux-musl.drv' failed with exit code 2
error: build of '/nix/store/nawjcsi75v3a73divaqy3vbx6fln3s8f-spirv-tools-2020-11-05-x86_64-unknown-linux-musl.drv' failed
```
**Notify maintainers**

@Flakebi

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- pkgsStatic.spirv-tools
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103197
