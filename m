From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: add update script
Date: Wed, 18 Aug 2021 19:38:43 +0000
Message-ID: <134538.rc691549827@nixpkgs.nixlore.dev>
In-Reply-To: <134538.rc691356058@nixpkgs.nixlore.dev>
References: <134538@nixpkgs.nixlore.dev> <134538.rc691356058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134538#discussion_r691549827
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/update.sh b/pkgs/servers/matrix-synapse/matrix-appservice-irc/update.sh
> @@ -0,0 +1,28 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p nodePackages.node2nix nodejs-12_x curl jq nix-update
> +
> +set -euo pipefail
> +# cd to the folder containing this script
> +cd $(dirname $0)
> +
> +CURRENT_VERSION=$(jq -r '.[0]."matrix-appservice-irc" | split("#") | .[1]' package.json)

`error: anonymous function at /home/piegames/Documents/git/nix/nixpkgs2/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix:1:1 called without required argument 'pkgs', at (string):1:7`

One would need to import the `nixpkgs` and then `callPackage`, at which point one could also simply import the nixpkgs and do `pkgs.matrix-appservice-irc.version`?
