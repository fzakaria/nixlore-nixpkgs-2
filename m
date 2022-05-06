From: "ajrouvoet" <ajrouvoet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infer: Static Analysis suite by Facebook
Date: Fri, 06 May 2022 09:37:58 +0000
Message-ID: <148048.c1119435119@nixpkgs.nixlore.dev>
In-Reply-To: <148048@nixpkgs.nixlore.dev>
References: <148048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148048#issuecomment-1119435119
X-GitHub-Login: ajrouvoet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of trying to compile from scratch I've tried to patch the provided binaries, using this derivation:
```
{ lib, stdenv, fetchurl, autoPatchelfHook, ncurses, zlib, libxml2 }:

let
  source = fetchurl {
    url = "https://github.com/facebook/infer/releases/download/v1.1.0/infer-linux64-v1.1.0.tar.xz";
    sha256 = "1m31fjldw8q1zxkpyhpz50b758h9dfadi609lzi96bj22hw4apaz";
  };

in

stdenv.mkDerivation {
  pname   = "infer";
  version = "1.1";

  src = source;

  buildInputs = [
    stdenv.cc.cc.lib
    ncurses
    zlib
    libxml2
  ];
  nativeBuildInputs = [ autoPatchelfHook ];

  unpackPhase = ''tar -xJf $src'';
  installPhase = ''
    cp -r ./infer-linux64-v1.1.0 $out;
  '';
}
```
This succeeds and I can run infer, but when I try to analyze a simple C file it fails because it cannot find the includes:
```
Capturing in make/cc mode...
/nix/store/wsqczkp0pra3sq65mw5fmlqk5zh2bjjg-infer-1.1/lib/infer/facebook-clang-plugins/clang/install/bin/clang-11: /nix/store/s1jg1iav1d9wgvcikybj2xizaj52a9ga-ncurses-6.2/lib/libtinfo.so.6: no version information available (required by /nix/store/wsqczkp0pra3sq65mw5fmlqk5zh2bjjg-infer-1.1/lib/infer/facebook-clang-plugins/clang/install/bin/clang-11)
lhd.c:1:10: fatal error: 'stdio.h' file not found
#include <stdio.h>
         ^~~~~~~~~
1 error generated.
Error: the following clang command did not run successfully:
    /nix/store/wsqczkp0pra3sq65mw5fmlqk5zh2bjjg-infer-1.1/lib/infer/facebook-clang-plugins/clang/install/bin/clang-11
    @/home/arjen/boolean_or/infer-out/tmp/clang_command_.tmp.3e8650.txt
  ++Contents of '/home/arjen/boolean_or/infer-out/tmp/clang_command_.tmp.3e8650.txt':
    "-cc1" "-load"
    "/nix/store/wsqczkp0pra3sq65mw5fmlqk5zh2bjjg-infer-1.1/lib/infer/infer/bin/../../facebook-clang-plugins/libtooling/build/FacebookClangPlugin.dylib"
    "-add-plugin" "BiniouASTExporter" "-plugin-arg-BiniouASTExporter" "-"
    "-plugin-arg-BiniouASTExporter" "PREPEND_CURRENT_DIR=1"
    "-plugin-arg-BiniouASTExporter" "MAX_STRING_SIZE=65535" "-cc1" "-triple"
    "x86_64-unknown-linux-gnu" "-emit-obj" "-mrelax-all" "-disable-free"
    "-disable-llvm-verifier" "-discard-value-names" "-main-file-name" "lhd.c"
    "-mrelocation-model" "static" "-mframe-pointer=all" "-fmath-errno"
    "-fno-rounding-math" "-mconstructor-aliases" "-munwind-tables"
    "-target-cpu" "x86-64" "-fno-split-dwarf-inlining" "-debugger-tuning=gdb"
    "-resource-dir"
    "/nix/store/wsqczkp0pra3sq65mw5fmlqk5zh2bjjg-infer-1.1/lib/infer/facebook-clang-plugins/clang/install/lib/clang/11.1.0"
    "-include"
    "/nix/store/wsqczkp0pra3sq65mw5fmlqk5zh2bjjg-infer-1.1/lib/infer/infer/bin/../lib/clang_wrappers/global_defines.h"
    "-internal-isystem" "/usr/local/include" "-internal-isystem"
    "/nix/store/wsqczkp0pra3sq65mw5fmlqk5zh2bjjg-infer-1.1/lib/infer/facebook-clang-plugins/clang/install/lib/clang/11.1.0/include"
    "-internal-externc-isystem" "/include" "-internal-externc-isystem"
    "/usr/include" "-Wno-ignored-optimization-argument" "-Wno-everything"
    "-fdebug-compilation-dir" "/home/arjen/boolean_or" "-ferror-limit" "19"
    "-fgnuc-version=4.2.1" "-o" "/tmp/nix-shell.mdcV24/lhd-cc8478.o" "-x" "c"
    "lhd.c" "-O0" "-include"
    "/nix/store/wsqczkp0pra3sq65mw5fmlqk5zh2bjjg-infer-1.1/lib/infer/infer/bin/../lib/clang_wrappers/global_defines.h"
    "-Wno-everything"
```
Is this progress?
