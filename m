From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Fri, 04 Mar 2022 02:33:30 +0000
Message-ID: <150898.rc819219910@nixpkgs.nixlore.dev>
In-Reply-To: <150898.rc817113303@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev> <150898.rc817113303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#discussion_r819219910
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/update.sh b/pkgs/servers/invidious/update.sh
> @@ -0,0 +1,99 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p common-updater-scripts curl crystal crystal2nix jq git gnused nix nix-prefetch-git nix-update pkg-config
> +git_url='https://github.com/iv-org/invidious.git'
> +git_branch='master'
> +git_dir='/var/tmp/invidious.git'

Interesting, I initially thought this was like how `/var/run` is symlinked to `/run` on NixOS, the same doesn't hold for `/var/tmp` and `/tmp` though. I'm thinking that `/var/tmp` is about the system-wide equivalent to the user-local `~/.cache`.

I think I'd probably still prefer the `XDG_CACHE_HOME` with the `~/.cache` fallback since it's configurable and a fairly popular [specification](https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html), but I think `/var/tmp` is fine too.
