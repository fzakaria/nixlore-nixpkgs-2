From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dmd D compiler update
Date: Wed, 11 Aug 2021 09:15:39 +0000
Message-ID: <127932.rc686650652@nixpkgs.nixlore.dev>
In-Reply-To: <127932.patch.faebde490ed1@nixpkgs.nixlore.dev>
References: <127932@nixpkgs.nixlore.dev> <127932.patch.faebde490ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127932#discussion_r686650652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/sourcebuild.nix b/pkgs/development/compilers/dmd/sourcebuild.nix
> @@ -0,0 +1,180 @@
> [...]
> +  patchPhase =
> +  lib.optionalString (builtins.compareVersions version "2.092.1" <= 0) ''
> +    patch -p1 -F3 --directory=druntime -i ${(fetchpatch {
> +      url = "https://github.com/dlang/druntime/commit/438990def7e377ca1f87b6d28246673bb38022ab.patch";
> +      sha256 = "0nxzkrd1rzj44l83j7jj90yz2cv01na8vn9d116ijnm85jl007b4";
> +    })}
> +
> +  '' + ''

From here it should be postPatch.
