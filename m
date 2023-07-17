From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Mon, 17 Jul 2023 16:52:24 +0000
Message-ID: <242681.rc1265645559@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1261590273@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1261590273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1265645559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    lockFile = ./gi-crystal/gi-crystal-shard.lock;
> +    patches = [./gi-crystal/gi-crystal.patch];
> +
> +    nativeBuildInputs = [ gobject-introspection ];
> +    buildInputs = [ libadwaita ];
> +
> +    doCheck = false;
> +    doInstallCheck = false;

> This happens because `make test-binding` set `GI_TYPELIB_PATH="./spec/build"` for binding generator

Just remove this and see if it works.
