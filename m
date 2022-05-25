From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp: remove trustme test dependency
Date: Wed, 25 May 2022 14:27:59 +0000
Message-ID: <173809.rc881725484@nixpkgs.nixlore.dev>
In-Reply-To: <173809.rc878974231@nixpkgs.nixlore.dev>
References: <173809@nixpkgs.nixlore.dev> <173809.rc878974231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173809#discussion_r881725484
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -67,6 +67,9 @@ buildPythonPackage rec {
>      pytest-mock
>      pytestCheckHook
>      re-assert
> +  ] ++ lib.optionals (!(stdenv.isDarwin && stdenv.isAarch64)) [

No, this is enough use of `pyopenssl` that nix refuses to evaluate the package.
