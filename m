From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc_multi: fix invalid 32bit glibc when cross compiling
Date: Sun, 12 Mar 2023 19:29:26 +0000
Message-ID: <220192.rc1133310626@nixpkgs.nixlore.dev>
In-Reply-To: <220192.rc1133299673@nixpkgs.nixlore.dev>
References: <220192@nixpkgs.nixlore.dev> <220192.rc1133299673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220192#discussion_r1133310626
X-GitHub-Login: Cynerd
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

Unfortunately, it won't work due to the issue described here: https://github.com/NixOS/nixpkgs/issues/212494#issuecomment-1404833636. The `buildPackages` is set with the build, and host platform is the same, and the target platform is cross-platform. The issue is that `pkgsi686Linux` set gets generated with the host and target set to the same platform, no matter the real host platform of the original set. It is limited in nixpkgs where it takes only `localSystem` and `crossSystem`; there is no way to specify "targetSystem" and thus no way to create a set where host and build are the same while target is different. The result is that this suggestion won't work.
