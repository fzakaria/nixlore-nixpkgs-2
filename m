From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-lib: fix module installation in the output
Date: Wed, 27 Sep 2023 06:54:03 +0000
Message-ID: <256543.rc1338128056@nixpkgs.nixlore.dev>
In-Reply-To: <256543.rc1335068682@nixpkgs.nixlore.dev>
References: <256543@nixpkgs.nixlore.dev> <256543.rc1335068682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256543#discussion_r1338128056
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

```
$ PKG_CONFIG_PATH="$(nix build 'nixpkgs#guile^dev' --print-out-paths)/lib/pkgconfig" PKG_CONFIG_GUILE_3_0_SITEDIR=/sometest , pkg-config guile-3.0 --variable=sitedir
/sometest
```

The override works as it should but looks like instead of using the pkg-config stuff in the guile.m4, it's using the functions in guile-ext.m4 which use $GUILE to get the variables other than `GUILE_SITE_DIR` :(
