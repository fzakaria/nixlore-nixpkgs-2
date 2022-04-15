From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej: fix gsettings schemas
Date: Fri, 15 Apr 2022 01:45:59 +0000
Message-ID: <134523.rc850982416@nixpkgs.nixlore.dev>
In-Reply-To: <134523.rc690993104@nixpkgs.nixlore.dev>
References: <134523@nixpkgs.nixlore.dev> <134523.rc690993104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134523#discussion_r850982416
X-GitHub-Login: SuperSandro2000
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

This can be simplified with `dpkg-deb -x`
