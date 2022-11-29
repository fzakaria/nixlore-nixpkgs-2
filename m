From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: init at 3.12.0a2
Date: Tue, 29 Nov 2022 01:04:53 +0000
Message-ID: <203468.rc1034200241@nixpkgs.nixlore.dev>
In-Reply-To: <203468.patch.adae7334e4a6@nixpkgs.nixlore.dev>
References: <203468@nixpkgs.nixlore.dev> <203468.patch.adae7334e4a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203468#discussion_r1034200241
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -264,7 +264,7 @@ in with passthru; stdenv.mkDerivation {
>            sha256 = "1h18lnpx539h5lfxyk379dxwr8m2raigcjixkf133l4xy3f4bzi2";
>          }
>      )
> -  ] ++ [
> +  ] ++ optionals (pythonOlder "3.12") [

These patches apply to distutils, which is not a thing anymore in 3.12.
