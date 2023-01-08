From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix replaceStdenv evaluation: avoid infinite recursion
Date: Sun, 08 Jan 2023 11:05:21 +0000
Message-ID: <144747.rc1064122990@nixpkgs.nixlore.dev>
In-Reply-To: <144747.patch.e2adbbf71a6d@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev> <144747.patch.e2adbbf71a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747#discussion_r1064122990
X-GitHub-Login: trofi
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

I think this change should not be needed if your overrides don't trigger a rebuild of `fetchurl`. If you do need to rebuild `fetchurl`I would suggest handling in the rest of overrides (added a separate longer comment as an alternative not to rebuild `fetchpatch`). WDYT?
