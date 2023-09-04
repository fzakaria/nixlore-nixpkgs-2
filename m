From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsNative: init
Date: Mon, 04 Sep 2023 13:38:10 +0000
Message-ID: <253261.rc1314960099@nixpkgs.nixlore.dev>
In-Reply-To: <253261.patch.12a76db671f0@nixpkgs.nixlore.dev>
References: <253261@nixpkgs.nixlore.dev> <253261.patch.12a76db671f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253261#discussion_r1314960099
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

```suggestion
    pkgsNative = nixpkgsFun {
      overlays = [
        (self': super': {
          pkgsNative = super';
        })
      ] ++ overlays;
      localSystem = stdenv.hostPlatform; crossSystem = null;
    }
```

the `otherPackageSets` other than `pkgsCross` do this
