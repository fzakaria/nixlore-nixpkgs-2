From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: allow substitutes for texlive packages
Date: Mon, 14 Jun 2021 22:06:43 +0000
Message-ID: <126458.rc651309767@nixpkgs.nixlore.dev>
In-Reply-To: <126458.rc650337355@nixpkgs.nixlore.dev>
References: <126458@nixpkgs.nixlore.dev> <126458.rc650337355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126458#discussion_r651309767
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -121,36 +121,31 @@ let
>        src = fetchurl { inherit urls sha512; };
>  
>        passthru = {
> -        inherit pname tlType version;
> -      } // lib.optionalAttrs (sha512 != "") { inherit src; };
> +        inherit pname src tlType version;

> I am also not sure if tarballs.nixos.org even serves tarballs for sha512 hashes, it might not.

It looks like it should

https://github.com/NixOS/nixpkgs/blob/8a362be5fee28b7081fe2c0a37a6b0c53498a4ae/maintainers/scripts/copy-tarballs.pl#L116

OTOH, are tarballs stuck at 19.09?
https://github.com/NixOS/nixos-org-configurations/blob/014895e4efe894f5dd4d026b78ab86bbecf38488/modules/tarball-mirror.nix#L14
