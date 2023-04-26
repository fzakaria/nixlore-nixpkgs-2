From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc13, gccgo13, gfortran13, gnat13: init at 13.1.0
Date: Wed, 26 Apr 2023 20:57:25 +0000
Message-ID: <228388.rc1178391742@nixpkgs.nixlore.dev>
In-Reply-To: <228388.patch.4b8b00f56c2c@nixpkgs.nixlore.dev>
References: <228388@nixpkgs.nixlore.dev> <228388.patch.4b8b00f56c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228388#discussion_r1178391742
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/13/default.nix b/pkgs/development/compilers/gcc/13/default.nix
> @@ -0,0 +1,355 @@
> [...]
> +        ../ppc-musl.patch
> +      ]
> +      # We only apply this patch when building a native toolchain for aarch64-darwin, as it breaks building
> +      # a foreign one: https://github.com/iains/gcc-12-branch/issues/18
> +      ++ optional (stdenv.isDarwin && stdenv.isAarch64 && buildPlatform == hostPlatform && hostPlatform == targetPlatform) (fetchpatch {
> +        name = "gcc-12-darwin-aarch64-support.patch";
> +        url = "https://github.com/Homebrew/formula-patches/raw/1d184289/gcc/gcc-12.2.0-arm.diff";
> +        sha256 = "sha256-omclLslGi/2yCV4pNBMaIpPDMW3tcz/RXdupbNbeOHA=";

```suggestion
        name = "gcc-13-darwin-aarch64-support.patch";
        url = "https://github.com/Homebrew/formula-patches/raw/5c206c47/gcc/gcc-13.1.0.diff";
        sha256 = "sha256-sMgA7nwE2ULa54t5g6VE6eJQYa69XvQrefi9U9f2t4g=";
```

Homebrew/homebrew-core#128954
