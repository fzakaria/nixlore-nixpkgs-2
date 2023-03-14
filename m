From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: support JIT
Date: Tue, 14 Mar 2023 10:55:22 +0000
Message-ID: <150801.c1467868321@nixpkgs.nixlore.dev>
In-Reply-To: <150801@nixpkgs.nixlore.dev>
References: <150801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150801#issuecomment-1467868321
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 current code:
```
    package = mkOption {
      type = package;
      description = "PostgreSQL package to use";
      default = pkgs.postgresql_13;
      defaultText = "pkgs.postgresql_13";
      # Patch in JIT support if needed
      # See https://github.com/NixOS/nixpkgs/pull/124804#issuecomment-864616931
      apply = x: if cfg.enableJit then (x.overrideAttrs (oA: {
        nativeBuildInputs = (oA.nativeBuildInputs or []) ++ [ pkgs.llvmPackages_latest.llvm pkgs.nukeReferences pkgs.patchelf ];
        configureFlags = (oA.configureFlags or []) ++ [ "--with-llvm" ];
        postPatch = ''
          ${oA.postPatch or ""}

          # Force lookup of jit stuff in $out instead of $lib
          substituteInPlace src/backend/jit/jit.c --replace pkglib_path \"$out/lib\"
          substituteInPlace src/backend/jit/llvm/llvmjit.c --replace pkglib_path \"$out/lib\"
          substituteInPlace src/backend/jit/llvm/llvmjit_inline.cpp --replace pkglib_path \"$out/lib\"
        '';

        # upstream enabled pie, which breaks the build: https://github.com/NixOS/nixpkgs/pull/124188
        hardeningEnable = [];

        postInstall = ''
          ${oA.postInstall or ""}

          # Move the bitcode and libllvmjit.so library out of $lib; otherwise, every client that
          # depends on libpq.so will also have libLLVM.so in its closure too, bloating it
          moveToOutput "lib/bitcode" "$out"
          moveToOutput "lib/llvmjit*" "$out"

          # In the case of JIT support, prevent a retained dependency on clang-wrapper
          substituteInPlace "$out/lib/pgxs/src/Makefile.global" --replace ${pkgs.llvmPackages_latest.stdenv.cc}/bin/clang clang
          nuke-refs $out/lib/llvmjit_types.bc $(find $out/lib/bitcode -type f)

          # Stop out depending on the default output of llvm
          substituteInPlace $out/lib/pgxs/src/Makefile.global \
            --replace ${pkgs.llvmPackages_latest.llvm.out}/bin "" \
            --replace '$(LLVM_BINPATH)/' ""

          # Stop out depending on the -dev output of llvm
          substituteInPlace $out/lib/pgxs/src/Makefile.global \
            --replace ${pkgs.llvmPackages_latest.llvm.dev}/bin/llvm-config llvm-config \
            --replace -I${pkgs.llvmPackages_latest.llvm.dev}/include ""

          # Stop lib depending on the -dev output of llvm
          rpath=$(patchelf --print-rpath $out/lib/llvmjit.so)
          nuke-refs -e $out $out/lib/llvmjit.so
          # Restore the correct rpath
          patchelf $out/lib/llvmjit.so --set-rpath "$rpath"
        '';
      })).override {
        stdenv = pkgs.llvmPackages_latest.stdenv;
      } else x;
    };
```

and yes, that code is running in production ;)
