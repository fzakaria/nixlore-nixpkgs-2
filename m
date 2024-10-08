From: "ehamberg" <ehamberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zydis: split zycore into separate derivation
Date: Tue, 08 Oct 2024 09:03:35 +0000
Message-ID: <211791.c2399279168@nixpkgs.nixlore.dev>
In-Reply-To: <211791@nixpkgs.nixlore.dev>
References: <211791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211791#issuecomment-2399279168
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, @athre0z. Sorry for digging up something this old, but I'm trying to build a project with a `find_package(zydis CONFIG REQUIRED)` in their `CMakeLists.txt` and after adding `zydis` to the nix dev environment, I get this error when running `cmake`:
```
CMake Error at /nix/store/rv1sx6lj8x5ffik7vzy0m3w0a4ci6pnx-cmake-3.29.6/share/cmake-3.29/Modules/CMakeFindDependencyMacro.cmake:76 (find_package):
  By not providing "FindZycore.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Zycore", but
  CMake did not find one.

  Could not find a package configuration file provided by "Zycore" with any
  of the following names:

    ZycoreConfig.cmake
    zycore-config.cmake

  Add the installation prefix of "Zycore" to CMAKE_PREFIX_PATH or set
  "Zycore_DIR" to a directory containing one of the above files.  If "Zycore"
  provides a separate development package or SDK, be sure it has been
  installed.
Call Stack (most recent call first):
  /nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/lib/cmake/zydis/zydis-config.cmake:30 (find_dependency)
  CMakeLists.txt:8 (find_package)
```
Should there have been a `ZycoreConfig.cmake`/`zycore-config.cmake` file installed as part of the `zydis` package?

  `$ find  /nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/`
`/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/bin
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/bin/ZydisInfo
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/bin/ZydisDisasm
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Generated
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Generated/EnumRegister.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Generated/EnumInstructionCategory.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Generated/EnumISAExt.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Generated/EnumMnemonic.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Generated/EnumISASet.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Utils.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Status.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Disassembler.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/SharedTypes.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Segment.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Mnemonic.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Zydis.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Formatter.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Decoder.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Internal
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Internal/DecoderData.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Internal/FormatterIntel.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Internal/FormatterBase.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Internal/EncoderData.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Internal/SharedData.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Internal/FormatterATT.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Internal/String.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Defines.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/DecoderTypes.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Encoder.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/ShortString.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/Register.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/MetaInfo.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/include/Zydis/FormatterBuffer.h
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/lib
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/lib/libZydis.a
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/lib/cmake
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/lib/cmake/zydis
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/lib/cmake/zydis/zydis-config-version.cmake
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/lib/cmake/zydis/zydis-config.cmake
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/lib/cmake/zydis/zydis-targets-release.cmake
/nix/store/n1x4n3bw11j8vkjgs2i5byi4vh4k6waz-zydis-4.1.0/lib/cmake/zydis/zydis-targets.cmake
`
