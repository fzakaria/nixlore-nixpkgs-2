From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add pkgs.callOverlay function
Date: Wed, 19 Apr 2023 11:09:40 +0000
Message-ID: <180557.rc1171184750@nixpkgs.nixlore.dev>
In-Reply-To: <180557.rc1171177518@nixpkgs.nixlore.dev>
References: <180557@nixpkgs.nixlore.dev> <180557.rc1171177518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180557#discussion_r1171184750
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
> @@ -7,5 +7,35 @@
> [...]
> +      callOverlay (final: prev: { a = 42; })
> +      => { a = 42 }
> +  */
> +  callOverlay = overlay:
> +    let
> +      newPkgs = overlay newPkgs pkgs // {
> +        pkgs = newPkgs;
> +        callPackage = pkgs.lib.callPackageWith newPkgs;

NB this still doesn't cover interactions between `extend` and `callOverlay`.

Also how about `affixOverlay` or `attachOverlay`? They're not properly merged into self like an overlay normally would, so I think it would be good to add an appropriate verb. `extend` already doesn't really suggest merging, so I tried to think of something that is even less "merge"-like.

EDIT: add "into self"
