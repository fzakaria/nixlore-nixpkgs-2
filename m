From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.numcodecs: condition avx2 support
Date: Wed, 05 Jul 2023 17:20:28 +0000
Message-ID: <241663.rc1253413616@nixpkgs.nixlore.dev>
In-Reply-To: <241663.patch.44779d9ee760@nixpkgs.nixlore.dev>
References: <241663@nixpkgs.nixlore.dev> <241663.patch.44779d9ee760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241663#discussion_r1253413616
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
> @@ -37,6 +38,10 @@ buildPythonPackage rec {
>      msgpack
>    ];
>  
> +  preBuild = if (stdenv.hostPlatform.isx86 && !stdenv.hostPlatform.avx2Support) then ''

Nit: Is the isx86 check necessary?
