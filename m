From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej: fix gsettings schemas
Date: Wed, 18 Aug 2021 21:03:04 +0000
Message-ID: <134523.rc691601477@nixpkgs.nixlore.dev>
In-Reply-To: <134523.rc690993104@nixpkgs.nixlore.dev>
References: <134523@nixpkgs.nixlore.dev> <134523.rc690993104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134523#discussion_r691601477
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej/default.nix b/pkgs/applications/editors/bluej/default.nix
> @@ -11,26 +12,52 @@ stdenv.mkDerivation rec {
> [...]
> +  sourceRoot = ".";
> +  preUnpack = ''
> +    unpackCmdHooks+=(_tryDebData)
> +    _tryDebData() {
> +      if ! [[ "$1" =~ \.deb$ ]]; then return 1; fi
> +      ar xf "$1"
> +      if ! [[ -e data.tar.xz ]]; then return 1; fi
> +      unpackFile data.tar.xz

This allows for overriding `src` without also having to override unpacking.
