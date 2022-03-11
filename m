From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on OpenCL render
Date: Fri, 11 Mar 2022 08:59:51 +0000
Message-ID: <97401.c1064908459@nixpkgs.nixlore.dev>
In-Reply-To: <97401@nixpkgs.nixlore.dev>
References: <97401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97401#issuecomment-1064908459
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *think* this should do it. It's ugly and there might be a better way but it should at least make it easy to test if it works for you.

```nix
self: super: {
  llvmPackages_rocm = super.llvmPackages_rocm // rec {
    llvm = (super.llvmPackages_rocm.llvm.override {
      enableSharedLibraries = false;
    }).overrideAttrs (_: { postPatch = ""; });

    # From pkgs/development/compilers/llvm/rocm/default.nix
    clang = super.wrapCCWith rec {
      cc = clang-unwrapped;
      extraBuildCommands = ''
        clang_version=`${cc}/bin/clang -v 2>&1 | grep "clang version " | grep -E -o "[0-9.-]+"`
        rsrc="$out/resource-root"
        mkdir "$rsrc"
        ln -s "${cc}/lib/clang/$clang_version/include" "$rsrc"
        ln -s "${compiler-rt}/lib" "$rsrc/lib"
        echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
        echo "--gcc-toolchain=${super.stdenv.cc.cc}" >> $out/nix-support/cc-cflags
        echo "-Wno-unused-command-line-argument" >> $out/nix-support/cc-cflags
        rm $out/nix-support/add-hardening.sh
        touch $out/nix-support/add-hardening.sh
      '';
    };

    clangNoCompilerRt = super.wrapCCWith rec {
      cc = clang-unwrapped;
      extraBuildCommands = ''
        clang_version=`${cc}/bin/clang -v 2>&1 | grep "clang version " | grep -E -o "[0-9.-]+"`
        rsrc="$out/resource-root"
        mkdir "$rsrc"
        ln -s "${cc}/lib/clang/$clang_version/include" "$rsrc"
        echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
        echo "--gcc-toolchain=${super.stdenv.cc.cc}" >> $out/nix-support/cc-cflags
        echo "-Wno-unused-command-line-argument" >> $out/nix-support/cc-cflags
        rm $out/nix-support/add-hardening.sh
        touch $out/nix-support/add-hardening.sh
      '';
    };

    clang-unwrapped =
      super.llvmPackages_rocm.clang-unwrapped.override { inherit lld llvm; };

    compiler-rt =
      super.llvmPackages_rocm.compiler-rt.override { inherit llvm; };

    lld = super.llvmPackages_rocm.lld.override { inherit llvm; };
  };
}
```
I'm still trying to figure out if there's a simpler fix (for example, overriding just `rocm-comgr`), but haven't been able to figure it out yet.
