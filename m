From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc13, gccgo13, gfortran13, gnat13: init at 13.1.0
Date: Wed, 26 Apr 2023 21:31:08 +0000
Message-ID: <228388.rc1178418704@nixpkgs.nixlore.dev>
In-Reply-To: <228388.patch.4b8b00f56c2c@nixpkgs.nixlore.dev>
References: <228388@nixpkgs.nixlore.dev> <228388.patch.4b8b00f56c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228388#discussion_r1178418704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/13/default.nix b/pkgs/development/compilers/gcc/13/default.nix
> @@ -0,0 +1,355 @@
> [...]
> +        ../gcc-12-gfortran-driving.patch
> +        ../ppc-musl.patch
> +      ]
> +      # We only apply this patch when building a native toolchain for aarch64-darwin, as it breaks building
> +      # a foreign one: https://github.com/iains/gcc-12-branch/issues/18
> +      ++ optional (stdenv.isDarwin && stdenv.isAarch64 && buildPlatform == hostPlatform && hostPlatform == targetPlatform) (fetchpatch {
> +        name = "gcc-13-darwin-aarch64-support.patch";
> +        url = "https://github.com/Homebrew/formula-patches/raw/5c206c47/gcc/gcc-13.1.0.diff";

Just noticed that we are using a short hash here

```suggestion
        url = "https://github.com/Homebrew/formula-patches/raw/5c206c47e2a08d522ec9795bb314346fff5fc4c5/gcc/gcc-13.1.0.diff";
```
