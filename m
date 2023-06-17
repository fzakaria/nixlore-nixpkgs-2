From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrcodegen: fix on darwin
Date: Sat, 17 Jun 2023 01:09:44 +0000
Message-ID: <237795.rc1232920023@nixpkgs.nixlore.dev>
In-Reply-To: <237795.rc1230180704@nixpkgs.nixlore.dev>
References: <237795@nixpkgs.nixlore.dev> <237795.rc1230180704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237795#discussion_r1232920023
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qrcodegen/default.nix b/pkgs/development/libraries/qrcodegen/default.nix
> @@ -14,9 +14,13 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-aci5SFBRNRrSub4XVJ2luHNZ2pAUegjgQ6pD9kpkaTY=";
>    };
>  
> -  preBuild = ''
> -    cd c/
> -  '';
> +  sourceRoot = "source/c";

I don't know about this being the proper way. Besides, it is not so appropriate because it relies on an undocumented feature of `fetchFromGitHub`, namely, using `source` as default `name` for the extracted directory. 
And worse, this default can be modified by the user of `fetchFromGitHub`.
