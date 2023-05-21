From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: use node18 + other fixes
Date: Sun, 21 May 2023 14:55:38 +0000
Message-ID: <233053.rc1199781190@nixpkgs.nixlore.dev>
In-Reply-To: <233053.patch.21cd3ea8b883@nixpkgs.nixlore.dev>
References: <233053@nixpkgs.nixlore.dev> <233053.patch.21cd3ea8b883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233053#discussion_r1199781190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/epgstation/default.nix b/pkgs/applications/video/epgstation/default.nix
> @@ -1,85 +1,91 @@
> [...]
> +    NODE_OPTIONS = "--openssl-legacy-provider";
> +  };
> 
> -      # Workaround for https://github.com/svanderburg/node2nix/issues/275
> -      sed -i -e "s|#!/usr/bin/env node|#! ${nodejs}/bin/node|" node_modules/node-gyp-build/bin.js
> +  postBuild = ''
> +    rm -rf client
> +    cp -r ${clientDir} client

Can we symlink this?
