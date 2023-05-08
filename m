From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan: fix Perl shebangs on darwin
Date: Mon, 08 May 2023 14:41:40 +0000
Message-ID: <230407.rc1187532186@nixpkgs.nixlore.dev>
In-Reply-To: <230407.rc1186862517@nixpkgs.nixlore.dev>
References: <230407@nixpkgs.nixlore.dev> <230407.rc1186862517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230407#discussion_r1187532186
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wakeonlan/default.nix b/pkgs/tools/networking/wakeonlan/default.nix
> @@ -13,6 +13,7 @@ perlPackages.buildPerlPackage rec {
>  
>    outputs = [ "out" ];
>  
> +  buildInputs = lib.optional stdenv.isDarwin shortenPerlShebang;

I'll raise another PR to update the manual and start a discussion there.

For now, I've moved it to `nativeBuildInputs` and tested on both darwin & NixOS, it works on both.
