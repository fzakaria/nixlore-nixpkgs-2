From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Sun, 01 May 2022 20:12:44 +0000
Message-ID: <170953.rc862516690@nixpkgs.nixlore.dev>
In-Reply-To: <170953.rc862514043@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.rc862514043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r862516690
X-GitHub-Login: dotlambda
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

What for? It's not used by `node2nix`. Unless you change to using `nodePackages`, in which case `package-lock.json` isn't needed
