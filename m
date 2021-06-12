From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: allow substitutes for texlive packages
Date: Sat, 12 Jun 2021 12:47:33 +0000
Message-ID: <126458.rc650389099@nixpkgs.nixlore.dev>
In-Reply-To: <126458.rc650337355@nixpkgs.nixlore.dev>
References: <126458@nixpkgs.nixlore.dev> <126458.rc650337355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126458#discussion_r650389099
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

> I have figured out how to run `find-tarballs.nix`. I might be right on this one:
> 
> ```shell
> nix-instantiate --json --strict --eval maintainers/scripts/find-tarballs.nix --arg expr '(import ./. {}).texlive.combined.scheme-full' | jq
> ```
> 
> shows the original texlive tarballs. But they disappear if I remove `src` from `passthru`.

Sure, but the `fetchurl` is not going to download them if the supplied hash is of the recursive hash of the unpacked directory.

> 
> Do we want the tarballs to be backed up?

I, personally, would prefer if they were backed up.
