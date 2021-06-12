From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: allow substitutes for texlive packages
Date: Sat, 12 Jun 2021 13:15:02 +0000
Message-ID: <126458.rc650391638@nixpkgs.nixlore.dev>
In-Reply-To: <126458.rc650337355@nixpkgs.nixlore.dev>
References: <126458@nixpkgs.nixlore.dev> <126458.rc650337355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126458#discussion_r650391638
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

Right, so `passthru.src` seems to give us the backup, but `fetchurl` won't use it.

I'd say, let's leave `passthru.src` in place so that at least the backup exists. We could add a flag similar to `useFixedHashes` to disable fetch&unpack, but keep the fixed hashes, to get some level of reproducibility.
