From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ploticus: Fix PREFAB settings, add test
Date: Sat, 18 Feb 2023 17:05:39 +0000
Message-ID: <216926.rc1111061143@nixpkgs.nixlore.dev>
In-Reply-To: <216926.patch.c7e4b3c96929@nixpkgs.nixlore.dev>
References: <216926@nixpkgs.nixlore.dev> <216926.patch.c7e4b3c96929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216926#discussion_r1111061143
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/ploticus/default.nix b/pkgs/tools/graphics/ploticus/default.nix
> @@ -62,6 +63,14 @@ stdenv.mkDerivation rec {
>      ln -s "pl" "$out/bin/ploticus"
>    '';
>  
> +  passthru.tests = {
> +    simple = runCommand "${pname}-test" {} ''
> +      # trivial test to see if the prefab path munging works
> +      mkdir $out/
> +      ${ploticus}/bin/pl pl -prefab scat inlinedata="A 1 2" x=2 y=3 -png -o $out/out.png

Might be nicer to use `finalAttrs.finalPackage` so it works even when the package is overridden. Example: https://github.com/NixOS/nixpkgs/commit/6bce3fc64efd39e7e6b6cc2917eb533afbe33719
