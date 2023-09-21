From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenfoot: 3.7.1 -> 3.8.0
Date: Thu, 21 Sep 2023 05:56:57 +0000
Message-ID: <256275.rc1332505240@nixpkgs.nixlore.dev>
In-Reply-To: <256275.patch.11e7a4161fc4@nixpkgs.nixlore.dev>
References: <256275@nixpkgs.nixlore.dev> <256275.patch.11e7a4161fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256275#discussion_r1332505240
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/greenfoot/default.nix b/pkgs/applications/editors/greenfoot/default.nix
> @@ -1,39 +1,62 @@
> [...]
> +  preUnpack = ''
> +    unpackCmdHooks+=(_tryDebData)
> +    _tryDebData() {
> +      if ! [[ "$1" =~ \.deb$ ]]; then return 1; fi
> +      ar xf $src
> +      if ! [[ -e data.tar.xz ]]; then return 1; fi
> +      unpackFile data.tar.xz
> +    }

Could `dpkg` be used to do the unpacking. it can be tried by just adding `dpkg` to `nativeBuildInputs` because it has a setup-hook.
