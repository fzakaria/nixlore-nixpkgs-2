From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsNative: init
Date: Mon, 04 Sep 2023 13:53:51 +0000
Message-ID: <253261.rc1314975681@nixpkgs.nixlore.dev>
In-Reply-To: <253261.rc1314960099@nixpkgs.nixlore.dev>
References: <253261@nixpkgs.nixlore.dev> <253261.rc1314960099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253261#discussion_r1314975681
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -182,6 +182,14 @@ let
> [...]
>                                lib.systems.examples;
>  
> +    # The logical inverse of pkgsCross, so that pkgs.pkgsCross.*.pkgsNative == pkgs,
> +    # (and pkgs.pkgsNative == pkgs).
> +    # This way, you can cross compile most things; but replace that one specific
> +    # package that fails to be cross compiled with the native one.
> +    pkgsNative =
> +      nixpkgsFun { localSystem = stdenv.hostPlatform; crossSystem = null; }

I still wonder why the hash is not the same

```
nix-repl> pkgsCross.aarch64-multiplatform.pkgsNative.bash
«derivation /nix/store/xk7bw18arb5k9kkajiflrfh9jgv6nxmw-bash-5.2-p15.drv»

nix-repl> pkgsCross.aarch64-multiplatform.pkgsNative.pkgsNative.bash
«derivation /nix/store/3qczm1q9j3553pxi8lvkwj8vqq1zx5lw-bash-5.2-p15.drv»
```

while it's the same in pkgsLLVM
```
nix-repl> pkgsCross.aarch64-multiplatform.pkgsLLVM.bash
«derivation /nix/store/xzv6bkf2ngca7xl19x4b8avzgsvr1jaq-bash-5.2-p15-aarch64-unknown-linux-gnu.drv»

nix-repl> pkgsCross.aarch64-multiplatform.pkgsLLVM.pkgsLLVM.bash
«derivation /nix/store/xzv6bkf2ngca7xl19x4b8avzgsvr1jaq-bash-5.2-p15-aarch64-unknown-linux-gnu.drv»
```
