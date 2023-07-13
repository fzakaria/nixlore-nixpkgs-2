From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Thu, 13 Jul 2023 15:14:30 +0000
Message-ID: <242681.rc1262711720@nixpkgs.nixlore.dev>
In-Reply-To: <242681.patch.df21f9e39c90@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.patch.df21f9e39c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1262711720
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  doInstallCheck = false;
> +
> +  buildPhase = ''
> +    mkdir lib/gi-crystal
> +    cp -r ${gi_crystal}/* lib/gi-crystal
> +
> +    shards build -Dpreview_mt --release --no-debug

This (along with the shard.patch) can be replaced with:

`crystal build ./src/collision.cr -Dpreview_mt --release --no-debug`
