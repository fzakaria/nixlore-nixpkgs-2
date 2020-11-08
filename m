From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortune-mod: 2.10.0 -> 3.2.0
Date: Sun, 08 Nov 2020 07:03:47 +0000
Message-ID: <102027.rc519265946@nixpkgs.nixlore.dev>
In-Reply-To: <102027.rc519161531@nixpkgs.nixlore.dev>
References: <102027@nixpkgs.nixlore.dev> <102027.rc519161531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102027#discussion_r519265946
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fortune/update.sh b/pkgs/tools/misc/fortune/update.sh
> @@ -0,0 +1,5 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl common-updater-scripts jq
> +
> +version="$(curl "https://api.github.com/repos/shlomif/fortune-mod/releases" | jq '.[0].name' --raw-output)"

> The github repo doesn't contain something in the release one,

Ah, that's unfortunate. But I think the nixpkgs-update logic also works when getting archives from GitHub releases with `fetchurl`. So I think it's best to fetchurl this from GitHub and then put a small comment above `src` why `fetchurl` is used rather than `fetchFromGitHub`.
