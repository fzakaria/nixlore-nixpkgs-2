From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: support JIT compilation for version >= 11
Date: Sun, 20 Jun 2021 21:57:45 +0000
Message-ID: <124804.c864616931@nixpkgs.nixlore.dev>
In-Reply-To: <124804@nixpkgs.nixlore.dev>
References: <124804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124804#issuecomment-864616931
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I did in my overlay so the closure doesn't grow too much (not a whole gigabyte). Parts of these are stolen from the old PR.
There is no runtime dependency on cc anymore.
```nix
self: super: {
  postgresql_13 = (super.postgresql_13.overrideAttrs (oA: {
    nativeBuildInputs = (oA.nativeBuildInputs or []) ++ [ super.llvmPackages_latest.llvm super.nukeReferences super.patchelf ];
    configureFlags = (oA.configureFlags or []) ++ [ "--with-llvm" ];
    postPatch = ''
      ${oA.postPatch or ""}

      # Force lookup of jit stuff in $out instead of $lib
      substituteInPlace src/backend/jit/jit.c --replace pkglib_path \"$out/lib\"
      substituteInPlace src/backend/jit/llvm/llvmjit.c --replace pkglib_path \"$out/lib\"
      substituteInPlace src/backend/jit/llvm/llvmjit_inline.cpp --replace pkglib_path \"$out/lib\"
    '';

    postInstall = ''
      ${oA.postInstall or ""}

      # Move the bitcode and libllvmjit.so library out of $lib; otherwise, every client that
      # depends on libpq.so will also have libLLVM.so in its closure too, bloating it
      moveToOutput "lib/bitcode" "$out"
      moveToOutput "lib/llvmjit*" "$out"

      # In the case of JIT support, prevent a retained dependency on clang-wrapper
      substituteInPlace "$out/lib/pgxs/src/Makefile.global" --replace ${super.llvmPackages_latest.stdenv.cc}/bin/clang clang
      nuke-refs $out/lib/llvmjit_types.bc $(find $out/lib/bitcode -type f)

      # Stop out depending on the default output of llvm
      substituteInPlace $out/lib/pgxs/src/Makefile.global \
        --replace ${super.llvmPackages_latest.llvm.out}/bin "" \
        --replace '$(LLVM_BINPATH)/' ""

      # Stop out depending on the -dev output of llvm
      substituteInPlace $out/lib/pgxs/src/Makefile.global \
        --replace ${super.llvmPackages_latest.llvm.dev}/bin/llvm-config llvm-config \
        --replace -I${super.llvmPackages_latest.llvm.dev}/include ""

      # Stop lib depending on the -dev output of llvm
      rpath=$(patchelf --print-rpath $out/lib/llvmjit.so)
      nuke-refs -e $out $out/lib/llvmjit.so
      # Restore the correct rpath
      patchelf $out/lib/llvmjit.so --set-rpath "$rpath"
    '';
  })).override {
    stdenv = super.llvmPackages_latest.stdenv;
  };
}
```

### Size comparison

||No JIT|JIT|Diff|
|-|-|-|-|
|`out` size |25M|97M|+72M|
|`out` closure size|305.3M|693.4M|+388.1M|
|`lib` size| 6.0M|5.9M|-0.1M|
|`lib` closure size|46.7M|46.5M|-0.2M|

### New dependencies of out

- `/nix/store/f3qba2h3b9krj1ir343f9r8m73by5rn3-llvm-11.1.0-lib`
- `/nix/store/niplk2w8g0ri0n8h07zyp1l3cbnzv7a2-glibc-2.32-46-dev`
