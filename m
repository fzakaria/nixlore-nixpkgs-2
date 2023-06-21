From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrcodegen: fix on darwin
Date: Wed, 21 Jun 2023 08:45:57 +0000
Message-ID: <237795.rc1236639439@nixpkgs.nixlore.dev>
In-Reply-To: <237795.rc1230180704@nixpkgs.nixlore.dev>
References: <237795@nixpkgs.nixlore.dev> <237795.rc1230180704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237795#discussion_r1236639439
X-GitHub-Login: wegank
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

That's actually... [documented](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#sourceroot-var-stdenv-sourceroot)?

> By default the `sourceRoot` is set to `"source"`. If you want to point to a sub-directory inside your project, you therefore need to set `sourceRoot = "source/my-sub-directory"`.
