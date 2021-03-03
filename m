From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spirv-headers: 1.5.3 -> 2020-01-27
Date: Wed, 03 Mar 2021 23:45:33 +0000
Message-ID: <114366.c790157082@nixpkgs.nixlore.dev>
In-Reply-To: <114366@nixpkgs.nixlore.dev>
References: <114366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114366#issuecomment-790157082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build:

```
Scanning dependencies of target SPIRV-Tools
[  4%] Building CXX object source/CMakeFiles/SPIRV-Tools.dir/util/bit_vector.cpp.o
[  5%] Building CXX object source/CMakeFiles/SPIRV-Tools.dir/util/string_utils.cpp.o
[  5%] Building CXX object source/CMakeFiles/SPIRV-Tools.dir/assembly_grammar.cpp.o
[  5%] Building CXX object source/CMakeFiles/SPIRV-Tools.dir/binary.cpp.o
[  6%] Building CXX object source/CMakeFiles/SPIRV-Tools.dir/diagnostic.cpp.o
[  6%] Building CXX object source/CMakeFiles/SPIRV-Tools.dir/disassemble.cpp.o
[  6%] Building CXX object source/CMakeFiles/SPIRV-Tools.dir/enum_string_mapping.cpp.o
[  7%] Building CXX object source/CMakeFiles/SPIRV-Tools.dir/ext_inst.cpp.o
[  7%] Building CXX object source/CMakeFiles/SPIRV-Tools.dir/extensions.cpp.o
[  7%] Building CXX object source/CMakeFiles/SPIRV-Tools.dir/libspirv.cpp.o
[  8%] Building CXX object source/CMakeFiles/SPIRV-Tools.dir/name_mapper.cpp.o
[  8%] Building CXX object source/CMakeFiles/SPIRV-Tools.dir/opcode.cpp.o
/build/source/source/opcode.cpp: In function 'int32_t spvOpcodeGeneratesType(SpvOp)':
/build/source/source/opcode.cpp:340:10: error: 'SpvOpTypeRayQueryProvisionalKHR' was not declared in this scope; did you mean 'SpvCapabilityRayQueryProvisionalKHR'?
  340 |     case SpvOpTypeRayQueryProvisionalKHR:
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |          SpvCapabilityRayQueryProvisionalKHR
make[2]: *** [source/CMakeFiles/SPIRV-Tools.dir/build.make:243: source/CMakeFiles/SPIRV-Tools.dir/opcode.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:764: source/CMakeFiles/SPIRV-Tools.dir/all] Error 2
make: *** [Makefile:160: all] Error 2
builder for '/nix/store/n0l83d4sgdaicyxfd8fmapxpxlxhbhic-spirv-tools-2020.2.drv' failed with exit code 2
error: build of '/nix/store/n0l83d4sgdaicyxfd8fmapxpxlxhbhic-spirv-tools-2020.2.drv' faile
```
