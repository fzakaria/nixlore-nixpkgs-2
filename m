From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: warn about use of stdenv.glibc
Date: Wed, 11 May 2022 04:28:43 +0000
Message-ID: <172391.rc869859026@nixpkgs.nixlore.dev>
In-Reply-To: <172391.rc869858632@nixpkgs.nixlore.dev>
References: <172391@nixpkgs.nixlore.dev> <172391.rc869858632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172391#discussion_r869859026
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/m17n-db/default.nix b/pkgs/tools/inputmethods/m17n-db/default.nix
> @@ -14,8 +14,7 @@ stdenv.mkDerivation rec {
>  
>    strictDeps = true;
>  
> -  configureFlags = lib.optional (stdenv ? glibc)
> -    "--with-charmaps=${stdenv.glibc.out}/share/i18n/charmaps"
> +  configureFlags = [ "--with-charmaps=${glibc.out}/share/i18n/charmaps" ]

Ah, it's a linux-only package.
