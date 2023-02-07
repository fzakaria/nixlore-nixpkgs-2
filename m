From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix out usage
Date: Tue, 07 Feb 2023 21:58:09 +0000
Message-ID: <215178.rc1099306249@nixpkgs.nixlore.dev>
In-Reply-To: <215178.patch.ed0fc947c85f@nixpkgs.nixlore.dev>
References: <215178@nixpkgs.nixlore.dev> <215178.patch.ed0fc947c85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215178#discussion_r1099306249
X-GitHub-Login: ajs124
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

you can also use `placeholder` for this.

also: please adjust the commit message to contributing.md
