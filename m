From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix replaceStdenv evaluation: avoid infinite recursion
Date: Sat, 30 Nov 2024 20:01:45 +0000
Message-ID: <144747.rc1864464599@nixpkgs.nixlore.dev>
In-Reply-To: <144747.rc1064122990@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev> <144747.rc1064122990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747#discussion_r1864464599
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -838,18 +838,22 @@ with pkgs;
> [...]
>                aclSupport = false;
>                attrSupport = false;
> -            };
> +              autoreconfHook = null;
> +              texinfo = null;
> +            }).overrideAttrs (_: {
> +              preBuild = "touch Makefile.in"; # avoid automake
> +            });

As someone who just used this patch: I'd defer to the simpler user-facing API (i.e. not asking the user to predicate behavior on whether or not `fetchurl` needed to be rebuilt). If I understand correctly, you're (@trofi) recommending some support to prevent users from needing to rebuild some things in some particular cases. However, in the case that you're doing so much work that you're rebuilding `fetchurl` you're probably okay paying the price to rebuild `fetchpatch` et al.
