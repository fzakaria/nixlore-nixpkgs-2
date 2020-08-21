From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relibc: build from source
Date: Fri, 21 Aug 2020 05:38:50 +0000
Message-ID: <95848.rc474419044@nixpkgs.nixlore.dev>
In-Reply-To: <95848.rc474417779@nixpkgs.nixlore.dev>
References: <95848@nixpkgs.nixlore.dev> <95848.rc474417779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95848#discussion_r474419044
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/relibc/default.nix b/pkgs/development/libraries/relibc/default.nix
> @@ -1,27 +1,72 @@
> [...]
> -stdenvNoCC.mkDerivation {
> -  name = "binary-relibc-latest";
> +let
> +  rpath = stdenvNoCC.lib.makeLibraryPath [
> +    buildPackages.stdenv.cc.libc
> +    "$out"
> +  ];
> +  bootstrapCrossRust = stdenvNoCC.mkDerivation {

> I would normally be pedantic and say this should be stdenvNoCC.mkDerivation

I assume that's a typo, because it's stdenvNoCC.mkDerivation already?
