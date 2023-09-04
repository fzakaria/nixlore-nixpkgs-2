From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsNative: init
Date: Mon, 04 Sep 2023 13:40:50 +0000
Message-ID: <253261.rc1314962767@nixpkgs.nixlore.dev>
In-Reply-To: <253261.rc1314960099@nixpkgs.nixlore.dev>
References: <253261@nixpkgs.nixlore.dev> <253261.rc1314960099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253261#discussion_r1314962767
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

Dunno if correct here

with this change

```nix
nix-repl> pkgsCross.aarch64-multiplatform.pkgsNative.bash
«derivation /nix/store/xk7bw18arb5k9kkajiflrfh9jgv6nxmw-bash-5.2-p15.drv»

nix-repl> pkgsCross.aarch64-multiplatform.pkgsNative.pkgsNative.bash
«derivation /nix/store/3qczm1q9j3553pxi8lvkwj8vqq1zx5lw-bash-5.2-p15.drv»
```

without

```nix
nix-repl> pkgsCross.aarch64-multiplatform.pkgsNative.bash
«derivation /nix/store/xk7bw18arb5k9kkajiflrfh9jgv6nxmw-bash-5.2-p15.drv»

nix-repl> pkgsCross.aarch64-multiplatform.pkgsNative.pkgsNative.bash
«derivation /nix/store/xk7bw18arb5k9kkajiflrfh9jgv6nxmw-bash-5.2-p15.drv»
```

if `pkgsNative = self';` then the hashes are same


for ref `pkgsLLVM`

```nix
nix-repl> pkgsLLVM.bash
«derivation /nix/store/c8fgbkk89y8019nbyqps8y48r5nk9zr6-bash-5.2-p15-x86_64-unknown-linux-gnu.drv»

nix-repl> pkgsLLVM.pkgsLLVM.bash
«derivation /nix/store/c8fgbkk89y8019nbyqps8y48r5nk9zr6-bash-5.2-p15-x86_64-unknown-linux-gnu.drv»
```
