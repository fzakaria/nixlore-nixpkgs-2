From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smpeg: fix handling of pkg-config
Date: Sat, 11 Jun 2022 15:26:17 +0000
Message-ID: <177297.rc895037687@nixpkgs.nixlore.dev>
In-Reply-To: <177297.patch.0f9a77f5cbcf@nixpkgs.nixlore.dev>
References: <177297@nixpkgs.nixlore.dev> <177297.patch.0f9a77f5cbcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177297#discussion_r895037687
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/smpeg/gtk.patch b/pkgs/development/libraries/smpeg/gtk.patch
> @@ -0,0 +1,15 @@
> [...]
> + 
> +   no_gtk=""
> + 
> +-  AC_PATH_PROG(PKG_CONFIG, pkg-config, no)
> +-
> +   if test x$PKG_CONFIG != xno ; then
> +-    if pkg-config --atleast-pkgconfig-version 0.7 ; then
> ++    if $PKG_CONFIG --atleast-pkgconfig-version 0.7 ; then

just substituting `if pkg-config` to `if $PKG_CONFIG` should be enough
