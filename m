From: "shashurup" <shashurup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix out usage
Date: Wed, 08 Feb 2023 15:40:09 +0000
Message-ID: <215178.rc1100323913@nixpkgs.nixlore.dev>
In-Reply-To: <215178.rc1099306249@nixpkgs.nixlore.dev>
References: <215178@nixpkgs.nixlore.dev> <215178.rc1099306249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215178#discussion_r1100323913
X-GitHub-Login: shashurup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-xcb/default.nix b/pkgs/development/guile-modules/guile-xcb/default.nix
> @@ -26,10 +26,12 @@ stdenv.mkDerivation rec {
>    ];
>  
>    configureFlags = [
> -    "--with-guile-site-dir=$out/share/guile/site"
> -    "--with-guile-site-ccache-dir=$out/share/guile/site"
> +    "--with-guile-site-dir=\${out}/share/guile/site"

I don't quite get the idea with a placeholder - @out@ doesn't get replaced automatically.
