From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 04 Mar 2021 06:03:01 +0000
Message-ID: <105026.rc587169144@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r587169144
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -481,6 +481,11 @@ stdenv.mkDerivation {
>        substituteAll ${../wrapper-common/utils.bash} $out/nix-support/utils.bash
>      ''
>  
> +    + optionalString stdenv.targetPlatform.isDarwin ''
> +      echo "-arch ${targetPlatform.darwinArch}" >> $out/nix-support/cc-cflags
> +      echo "-m${targetPlatform.darwinPlatform}-version-min=${targetPlatform.darwinMinVersion}" >> $out/nix-support/cc-cflags-before

Clang allows both `macos` and `macosx`:

* https://github.com/llvm/llvm-project/blob/llvmorg-11.1.0/clang/include/clang/Driver/Options.td#L2225-L2228

The former was introduced here:

* https://github.com/llvm/llvm-project/commit/921ab758548f2b9b611a4769c1d34ab46650ac5d

But GCC (working on a PR) only takes `macosx`:

* https://github.com/gcc-mirror/gcc/blob/releases/gcc-10.2.0/gcc/config/darwin.opt#L65-L69

This results in errors when compiling anything with GCC:

```
g++ -O2 -g rig.cc -o rig -Wall -DDATADIR="\"/nix/store/dlz0hkf17qdh84cnpjamawi0p41y8qcj-rig-1.11/share/rig\""
g++: error: unrecognized command-line option '-mmacos-version-min=11.0'; did you mean '-mmacosx-version-min='?
```

Should we switch back to `macosx` or do something else?
