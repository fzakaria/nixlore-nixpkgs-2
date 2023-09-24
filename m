From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-lib: fix module installation in the output
Date: Sun, 24 Sep 2023 06:38:19 +0000
Message-ID: <256543.rc1335132569@nixpkgs.nixlore.dev>
In-Reply-To: <256543.rc1335068682@nixpkgs.nixlore.dev>
References: <256543@nixpkgs.nixlore.dev> <256543.rc1335068682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256543#discussion_r1335132569
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-lib/default.nix b/pkgs/development/guile-modules/guile-lib/default.nix
> @@ -16,13 +17,20 @@ stdenv.mkDerivation rec {
> [...]
>      texinfo
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace configure.ac \
> +      --replace 'SITEDIR="$datadir/guile-lib"' 'SITEDIR=$datadir/guile/site/$GUILE_EFFECTIVE_VERSION' \
> +      --replace 'SITECCACHEDIR="$libdir/guile-lib/guile/$GUILE_EFFECTIVE_VERSION/site-ccache"' 'SITECCACHEDIR="$libdir/guile/$GUILE_EFFECTIVE_VERSION/site-ccache"'
> +  '';

Looks like pkg-config is used to get the build vars

Please try
```nix
PKG_CONFIG_GUILE_${builtins.replaceStrings ["."] ["_"] guile.effectiveVersion}_SITEDIR = "${placeholder "out"}/${guile.siteDir}";
PKG_CONFIG_GUILE_${builtins.replaceStrings ["."] ["_"] guile.effectiveVersion}_SITECCACHEDIR = "${placeholder "out"}/${guile.siteCcacheDir}";
```
(Typed on phone so there may be mistakes)

With the previously mentioned configure option
