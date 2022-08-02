From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: add darwin support
Date: Tue, 02 Aug 2022 21:38:53 +0000
Message-ID: <184293.rc936048660@nixpkgs.nixlore.dev>
In-Reply-To: <184293.rc935622090@nixpkgs.nixlore.dev>
References: <184293@nixpkgs.nixlore.dev> <184293.rc935622090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184293#discussion_r936048660
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -103,7 +106,7 @@ stdenv.mkDerivation rec {
>      # though, so we need to replace the absolute path with a local one during build.
>      # We are using a symlink that will be overridden during installation.
>      mkdir -p $out/lib
> -    ln -s $PWD/src/libtracker-sparql/libtracker-sparql-3.0.so $out/lib/libtracker-sparql-3.0.so.0
> +    ln -s $PWD/src/libtracker-sparql/libtracker-sparql-3.0${if stdenv.isDarwin then ".0.dylib" else ".so"} $out/lib/libtracker-sparql-3.0${if stdenv.isDarwin then ".0.dylib" else ".so.0"}

Done...?
