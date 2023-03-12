From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc_multi: fix invalid 32bit glibc when cross compiling
Date: Sun, 12 Mar 2023 18:07:49 +0000
Message-ID: <220192.rc1133299673@nixpkgs.nixlore.dev>
In-Reply-To: <220192.patch.3f2a4831f689@nixpkgs.nixlore.dev>
References: <220192@nixpkgs.nixlore.dev> <220192.patch.3f2a4831f689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220192#discussion_r1133299673
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20193,7 +20193,11 @@ with pkgs;
> [...]
>  
>    glibc_multi = callPackage ../development/libraries/glibc/multi.nix {
> -    glibc32 = pkgsi686Linux.glibc;
> +    # The buildPackages is required for cross-compilation. The pkgsi686Linux set
> +    # has target and host always set to the same value based on target platform
> +    # of the current set. We need host to be same as build to correctly get i686
> +    # variant of glibc.
> +    glibc32 = pkgsi686Linux.buildPackages.glibc;

Not sure if `buildPackages.pkgsi686Linux.glibc` would work, but if so maybe less confusing, because it's then analogous to any other case where we take stuff from buildPackages.
