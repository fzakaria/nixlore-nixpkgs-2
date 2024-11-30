From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix replaceStdenv evaluation: avoid infinite recursion
Date: Sat, 30 Nov 2024 21:39:56 +0000
Message-ID: <144747.rc1864560115@nixpkgs.nixlore.dev>
In-Reply-To: <144747.rc1064122990@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev> <144747.rc1064122990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747#discussion_r1864560115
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

I don't worry about the rebuilds. The problem happened here because the overlay introduced a dependency cycle which was not there initially. The change is a workaround for a specific case of newly introduced loop.

It's a workaround I don't feel good about: conditionally disabling `autoreconf` on `coreutils` is not great. It would be easier to accept the change if it was a change that strips (or adds) some dependencies unconditionally.

If others think this change is reasonable to break this particular loop type then so be it. I still think it's the overlay user's responsibility to untangle new dependency cycles they introduce.

And to state the obvious: i'm not an authority on `stdenv` (or anything in `nixpkgs`).
