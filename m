From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Sun, 01 May 2022 20:07:17 +0000
Message-ID: <170953.rc862516213@nixpkgs.nixlore.dev>
In-Reply-To: <170953.rc862514043@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.rc862514043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r862516213
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/generate-dependencies.sh b/pkgs/servers/photoprism/generate-dependencies.sh
> @@ -0,0 +1,14 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/tarball/21.11 -i bash -p nodePackages.node2nix curl
> +
> +version="220302-0059f429"
> +base_url="https://raw.githubusercontent.com/photoprism/photoprism/${version}/frontend"
> +
> +curl "${base_url}/package.json" > package.json

When bumping, won't we need to fetch the `package.json` in case it's updated?
