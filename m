From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: init at 3.12.0a2
Date: Tue, 29 Nov 2022 01:04:08 +0000
Message-ID: <203468.rc1034199867@nixpkgs.nixlore.dev>
In-Reply-To: <203468.patch.adae7334e4a6@nixpkgs.nixlore.dev>
References: <203468@nixpkgs.nixlore.dev> <203468.patch.adae7334e4a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203468#discussion_r1034199867
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -333,14 +333,11 @@ in with passthru; stdenv.mkDerivation {
> [...]
> -    "CFLAGS=-I${libxcrypt}/include"
> -    "LIBS=-L${libxcrypt}/lib"
>    ] ++ optionals tzdataSupport [
>      "--with-tzpath=${tzdata}/share/zoneinfo"
>    ] ++ optional static "LDFLAGS=-static";
>  
> -  preConfigure = ''
> +  preConfigure = optionalString (pythonOlder "3.12") ''

Python 3.12 has no setup.py anymore.
