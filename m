From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin4: 6.12 -> 6.13, add email module options
Date: Thu, 22 Sep 2022 15:21:14 +0000
Message-ID: <188575.rc977791954@nixpkgs.nixlore.dev>
In-Reply-To: <188575.rc960636898@nixpkgs.nixlore.dev>
References: <188575@nixpkgs.nixlore.dev> <188575.rc960636898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188575#discussion_r977791954
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/update.sh b/pkgs/tools/admin/pgadmin/update.sh
> @@ -0,0 +1,25 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl wget jq yarn2nix yarn common-updater-scripts
> +
> +set -eu -o pipefail
> +
> +nixpkgs="$(git rev-parse --show-toplevel)"

This is basically the same error as before:
```
error: string './../../../..' doesn't represent an absolute path

       at «string»:1:2:

            1| (import "./../../../.." { config = {}; overlays = []; }).pgadmin4.version
             |  ^
(use '--show-trace' to show detailed location information)
```
