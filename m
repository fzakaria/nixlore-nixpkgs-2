From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: 8.9 -> 9.2
Date: Fri, 23 Oct 2020 11:40:44 +0000
Message-ID: <101447.rc510824038@nixpkgs.nixlore.dev>
In-Reply-To: <101447.rc510728239@nixpkgs.nixlore.dev>
References: <101447@nixpkgs.nixlore.dev> <101447.rc510728239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101447#discussion_r510824038
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sagelib.nix b/pkgs/applications/science/math/sage/sagelib.nix
> @@ -51,6 +52,8 @@
>  , libbraiding
>  , gmpy2
>  , pplpy
> +, sqlite # FIXME

To determine where the dependencies come from. The dependency to `gaic` is explicitly mentioned in [the official document](https://wiki.sagemath.org/ReleaseTours/sage-9.2):

> The packages giacpy_sage and sage_brial have been merged into sagelib as sage.libs.giac and sage.rings.polynomial.pbori.

However, I have no idea about SQLite and Boehm GC (libgc). libgc especially *smells;* there might be a lack of build-time configuration or something. That is why I marked here.

Surely they are not clear to others, I will add some more words. Thank you for your comment!
