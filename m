From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: allow substitutes for texlive packages
Date: Sat, 12 Jun 2021 11:17:14 +0000
Message-ID: <126458.rc650381009@nixpkgs.nixlore.dev>
In-Reply-To: <126458.rc650337310@nixpkgs.nixlore.dev>
References: <126458@nixpkgs.nixlore.dev> <126458.rc650337310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126458#discussion_r650381009
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -121,36 +121,31 @@ let
> [...]
> +      }
>  
>      else runCommand "texlive-${tlName}"
> -      ( { # lots of derivations, not meant to be cached
> +      # hash yet to be computed -> build locally, do not cache
> +      ( {
>            preferLocalBuild = true; allowSubstitutes = false;
>            inherit passthru;

I meant to say
> And below `unpackCmd ''"$src"''`
