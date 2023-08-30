From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarml: unstable-2023-07-25 -> unstable-2023-08-25
Date: Wed, 30 Aug 2023 17:58:59 +0000
Message-ID: <252169.rc1310637983@nixpkgs.nixlore.dev>
In-Reply-To: <252169.patch.e9a940000260@nixpkgs.nixlore.dev>
References: <252169@nixpkgs.nixlore.dev> <252169.patch.e9a940000260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252169#discussion_r1310637983
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lunarml/default.nix b/pkgs/development/compilers/lunarml/default.nix
> @@ -37,18 +34,22 @@ stdenvNoCC.mkDerivation {
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $doc/lunarml $out/{bin,lib}
>      cp -r bin $out
>      cp -r lib $out
> -    cp -r doc/* README.* LICENSE* $doc/${pname}
> -    cp -r example $doc/${pname}
> +    cp -r doc/* README.* LICENSE* $doc/lunarml

This is not Archlinux.
Please remove license, we have `meta.license` already.
