From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlykey: init at 5.3.3
Date: Thu, 19 Aug 2021 21:28:22 +0000
Message-ID: <134838.rc692499548@nixpkgs.nixlore.dev>
In-Reply-To: <134838.rc692429612@nixpkgs.nixlore.dev>
References: <134838@nixpkgs.nixlore.dev> <134838.rc692429612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134838#discussion_r692499548
X-GitHub-Login: kalbasit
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

Yep, thanks for the reminder. I moved to using the latest supported by node2nix, `--nodejs-14`.
