From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsNative: init
Date: Mon, 04 Sep 2023 14:34:12 +0000
Message-ID: <253261.rc1315017651@nixpkgs.nixlore.dev>
In-Reply-To: <253261.rc1314960099@nixpkgs.nixlore.dev>
References: <253261@nixpkgs.nixlore.dev> <253261.rc1314960099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253261#discussion_r1315017651
X-GitHub-Login: kip93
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

I'm getting the correct hashes?
```nix
# build == host == aarch64-linux
nix-repl> pkgs = import ./. { localSystem.config = "aarch64-unknown-linux-gnu"; } 

nix-repl> pkgs.hello
«derivation /nix/store/440grns9r25bhcs6jcw16lr6glszgpw4-hello-2.12.1.drv»

nix-repl> pkgs.pkgsNative.hello
«derivation /nix/store/440grns9r25bhcs6jcw16lr6glszgpw4-hello-2.12.1.drv»

nix-repl> pkgs.pkgsNative.pkgsNative.hello
«derivation /nix/store/440grns9r25bhcs6jcw16lr6glszgpw4-hello-2.12.1.drv»

# build == x86_64-linux != host == aarch64-linux
nix-repl> pkgs = import ./. { }

nix-repl> pkgs.pkgsCross.aarch64-multiplatform.pkgsNative.hello
«derivation /nix/store/440grns9r25bhcs6jcw16lr6glszgpw4-hello-2.12.1.drv»

nix-repl> pkgs.pkgsCross.aarch64-multiplatform.pkgsNative.pkgsNative.hello
«derivation /nix/store/440grns9r25bhcs6jcw16lr6glszgpw4-hello-2.12.1.drv»
```
