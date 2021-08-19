From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlykey: init at 5.3.3
Date: Thu, 19 Aug 2021 19:40:07 +0000
Message-ID: <134838.rc692429612@nixpkgs.nixlore.dev>
In-Reply-To: <134838.patch.f4498d111821@nixpkgs.nixlore.dev>
References: <134838@nixpkgs.nixlore.dev> <134838.patch.f4498d111821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134838#discussion_r692429612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onlykey/generate.sh b/pkgs/tools/security/onlykey/generate.sh
> @@ -0,0 +1,5 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p nodePackages.node2nix
> +
> +# XXX: --development is given here because we need access to gulp in order to build OnlyKey.
> +exec node2nix --nodejs-10 --development -i pkg.json -c onlykey.nix -e ../../../development/node-packages/node-env.nix --no-copy-node-env

Can we use a newer node version?
```suggestion
exec node2nix --nodejs-10 --development -i package.json -c onlykey.nix -e ../../../development/node-packages/node-env.nix --no-copy-node-env
```
