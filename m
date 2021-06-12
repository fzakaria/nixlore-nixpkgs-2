From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: allow substitutes for texlive packages
Date: Sat, 12 Jun 2021 11:16:06 +0000
Message-ID: <126458.rc650380888@nixpkgs.nixlore.dev>
In-Reply-To: <126458.rc650337355@nixpkgs.nixlore.dev>
References: <126458@nixpkgs.nixlore.dev> <126458.rc650337355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126458#discussion_r650380888
X-GitHub-Login: veprbl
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

That is a good question. find-tarballs will ignore `fetchurl` that has non-empty `postFetch`
https://github.com/NixOS/nixpkgs/blob/be976cdda9fcb41402be7ba1d09166e094e5e0f5/maintainers/scripts/find-tarballs.nix#L19-L23
At the same time, the hashed mirrors are queried with the hash that was supplied to the `fetchurl`, which in this case is not the hash of the original tarball.

Basically we are going to lose the tarballs.nixos.org backup if we go with the `fixedHash != null` condition.
