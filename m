From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan: fix Perl shebangs on darwin
Date: Sun, 07 May 2023 19:20:23 +0000
Message-ID: <230407.rc1186901846@nixpkgs.nixlore.dev>
In-Reply-To: <230407.rc1186862517@nixpkgs.nixlore.dev>
References: <230407@nixpkgs.nixlore.dev> <230407.rc1186862517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230407#discussion_r1186901846
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wakeonlan/default.nix b/pkgs/tools/networking/wakeonlan/default.nix
> @@ -13,6 +13,7 @@ perlPackages.buildPerlPackage rec {
>  
>    outputs = [ "out" ];
>  
> +  buildInputs = lib.optional stdenv.isDarwin shortenPerlShebang;

Looks like it's time to fix the manual.
