From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: unpack and expose useful tlpkg/ content; run postaction scripts
Date: Sat, 13 May 2023 22:52:54 +0000
Message-ID: <227803.rc1193048750@nixpkgs.nixlore.dev>
In-Reply-To: <227803.patch.1623309ee2df@nixpkgs.nixlore.dev>
References: <227803@nixpkgs.nixlore.dev> <227803.patch.1623309ee2df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227803#discussion_r1193048750
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -82,21 +81,19 @@ let
> [...]
>    # create a TeX package: an attribute set { pkgs = [ ... ]; ... } where pkgs is a list of derivations
>    mkTLPkg = pname: attrs:
>      let
>        version = attrs.version or (toString attrs.revision);
>        mkPkgV = tlType: let
>          pkg = attrs // {
> -          sha512 = attrs.sha512.${tlType};
> +          sha512 = attrs.sha512.${tlType} or attrs.sha512.run;

What is this needed for?
