From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej: fix gsettings schemas
Date: Wed, 18 Aug 2021 07:52:58 +0000
Message-ID: <134523.rc690993104@nixpkgs.nixlore.dev>
In-Reply-To: <134523.patch.cc222b4fea66@nixpkgs.nixlore.dev>
References: <134523@nixpkgs.nixlore.dev> <134523.patch.cc222b4fea66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134523#discussion_r690993104
X-GitHub-Login: chvp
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

Same here. We know we're going to be unpack the deb and the containing data.tar.xz, so why try to make this generic?
