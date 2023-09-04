From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsNative: init
Date: Mon, 04 Sep 2023 15:09:04 +0000
Message-ID: <253261.rc1315049214@nixpkgs.nixlore.dev>
In-Reply-To: <253261.rc1314960099@nixpkgs.nixlore.dev>
References: <253261@nixpkgs.nixlore.dev> <253261.rc1314960099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253261#discussion_r1315049214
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

Doing this little work around fixes the issue

```diff
 (self': super': {
-  pkgsNative = super';
+  pkgsNative = super'.pkgsNative or super';
 })
```

```nix
nix-repl> pkgs = import ./. { }                                                    

nix-repl> pkgs.pkgsCross.aarch64-multiplatform.pkgsNative.pkgsNative.bash          
«derivation /nix/store/xk7bw18arb5k9kkajiflrfh9jgv6nxmw-bash-5.2-p15.drv»

nix-repl> pkgs.pkgsCross.aarch64-multiplatform.pkgsNative.bash            
«derivation /nix/store/xk7bw18arb5k9kkajiflrfh9jgv6nxmw-bash-5.2-p15.drv»

nix-repl> pkgs = import ./. { localSystem.config = "aarch64-unknown-linux-gnu"; }          

nix-repl> pkgs.bash                                                               
«derivation /nix/store/xk7bw18arb5k9kkajiflrfh9jgv6nxmw-bash-5.2-p15.drv»

nix-repl> pkgs.pkgsNative.bash
«derivation /nix/store/xk7bw18arb5k9kkajiflrfh9jgv6nxmw-bash-5.2-p15.drv»
```

Though it somehow does not look right to me.
