From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mutagen: fix default output not containg code
Date: Fri, 15 Apr 2022 16:18:18 +0000
Message-ID: <168738.rc851358120@nixpkgs.nixlore.dev>
In-Reply-To: <168738.rc851006793@nixpkgs.nixlore.dev>
References: <168738@nixpkgs.nixlore.dev> <168738.rc851006793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168738#discussion_r851358120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mutagen/default.nix b/pkgs/development/python-modules/mutagen/default.nix
> @@ -25,10 +25,7 @@ buildPythonPackage rec {
>      sha256 = "6397602efb3c2d7baebd2166ed85731ae1c1d475abca22090b7141ff5034b3e1";
>    };
>  
> -  outputs = [
> -    "doc"
> -    "out"
> -  ];
> +  outputs = [ "out" "doc" ];

Yeah, we where using the doc output. https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/multiple-output.chapter.md#using-a-split-package-sec-multiple-outputs-using-split-packages=
