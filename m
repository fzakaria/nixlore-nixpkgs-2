From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortune-mod: 2.10.0 -> 3.2.0
Date: Sun, 08 Nov 2020 01:49:00 +0000
Message-ID: <102027.rc519244199@nixpkgs.nixlore.dev>
In-Reply-To: <102027.rc519161531@nixpkgs.nixlore.dev>
References: <102027@nixpkgs.nixlore.dev> <102027.rc519161531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102027#discussion_r519244199
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fortune/update.sh b/pkgs/tools/misc/fortune/update.sh
> @@ -0,0 +1,5 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl common-updater-scripts jq
> +
> +version="$(curl "https://api.github.com/repos/shlomif/fortune-mod/releases" | jq '.[0].name' --raw-output)"

The github repo doesn't contain something in the release one, which are mainly about document. We can build them from the source but it will invole many other building tools which are not on nixpkgs(some perl packages and others). Furthermore, the build process is a bit complicated. I don't think use the github source is a good selection. 

Could we use fetchurl with the github release instead of `fetchFromGithuh`
