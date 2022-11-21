From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Mon, 21 Nov 2022 19:54:40 +0000
Message-ID: <193682.rc1028462335@nixpkgs.nixlore.dev>
In-Reply-To: <193682.rc1020975864@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.rc1020975864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1028462335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/update.sh b/pkgs/development/tools/marksman/update.sh
> @@ -0,0 +1,18 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
> +#shellcheck shell=bash
> +
> +set -eu -o pipefail
> +shopt -s inherit_errexit
> +
> +version=$(curl -s https://api.github.com/repos/artempyanykh/marksman/releases/latest | jq -r .tag_name)

I just did a double check and it seems to expand correct. I think we are missing an outer quote, so it is resplit.
