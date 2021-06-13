From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: allow substitutes for texlive packages
Date: Sun, 13 Jun 2021 15:22:36 +0000
Message-ID: <126458.rc650540975@nixpkgs.nixlore.dev>
In-Reply-To: <126458.rc650337355@nixpkgs.nixlore.dev>
References: <126458@nixpkgs.nixlore.dev> <126458.rc650337355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126458#discussion_r650540975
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

Ok, let's start with the minimum possible change so that it's trivial to backport to 21.05. I can remove fetch&unpack (and simplify the surrounding code) in a second PR.
