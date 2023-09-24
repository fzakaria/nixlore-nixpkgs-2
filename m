From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-lib: fix module installation in the output
Date: Sun, 24 Sep 2023 04:50:50 +0000
Message-ID: <256543.rc1335101231@nixpkgs.nixlore.dev>
In-Reply-To: <256543.rc1335068682@nixpkgs.nixlore.dev>
References: <256543@nixpkgs.nixlore.dev> <256543.rc1335068682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256543#discussion_r1335101231
X-GitHub-Login: foo-dogsquared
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

> Any idea why only we(nixpkgs) need this change?

guile-lib module is placed at `$out/share/guile-lib` which is not part of Guile's search path (`$out/share/guile/$GUILE_EFFECTIVE_VERSION/site`).

> There's a --with-guile-site configure option that the gentoo and netbsd packages are using. can you try it instead of substituting?

`--with-guile-site` makes it so the module is installed at Guile's store path instead of the package's own output path. Basically, not possible.
