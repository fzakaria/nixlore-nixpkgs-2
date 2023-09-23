From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-lib: fix module installation in the output
Date: Sat, 23 Sep 2023 21:19:18 +0000
Message-ID: <256543.rc1335068682@nixpkgs.nixlore.dev>
In-Reply-To: <256543.patch.08070c94d93c@nixpkgs.nixlore.dev>
References: <256543@nixpkgs.nixlore.dev> <256543.patch.08070c94d93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256543#discussion_r1335068682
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

Any idea why only we(nixpkgs) need this change?
