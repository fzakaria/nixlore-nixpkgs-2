From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trealla: only put valgrind in checkInputs if not darwin
Date: Sun, 05 Mar 2023 06:54:42 +0000
Message-ID: <219568.rc1125608262@nixpkgs.nixlore.dev>
In-Reply-To: <219568.patch.72ac00005530@nixpkgs.nixlore.dev>
References: <219568@nixpkgs.nixlore.dev> <219568.patch.72ac00005530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219568#discussion_r1125608262
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/trealla/default.nix b/pkgs/development/interpreters/trealla/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ xxd ];
>    buildInputs = [ readline openssl libffi ];
> -  checkInputs = [ valgrind ];
> +  checkInputs = lib.optionals (!stdenv.isDarwin) [ valgrind ];

Valgrind builds still work on [x86_64-darwin](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.valgrind.x86_64-darwin) so this should instead be:

```suggestion
  checkInputs = lib.optionals (!(stdenv.isDarwin && stdenv.isAarch64)) [ valgrind ];
```
