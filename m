From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrcodegen: fix on darwin
Date: Fri, 23 Jun 2023 02:55:58 +0000
Message-ID: <237795.rc1239269037@nixpkgs.nixlore.dev>
In-Reply-To: <237795.rc1230180704@nixpkgs.nixlore.dev>
References: <237795@nixpkgs.nixlore.dev> <237795.rc1230180704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237795#discussion_r1239269037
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

> > By default the `sourceRoot` is set to `"source"`. If you want to point to a sub-directory inside your project, you therefore need to set `sourceRoot = "source/my-sub-directory"`.

What are the cases in which this default is modified?
