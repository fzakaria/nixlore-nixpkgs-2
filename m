From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: add update-script
Date: Sat, 16 Jul 2022 02:24:40 +0000
Message-ID: <181127.rc922613330@nixpkgs.nixlore.dev>
In-Reply-To: <181127.patch.aab480ef35fe@nixpkgs.nixlore.dev>
References: <181127@nixpkgs.nixlore.dev> <181127.patch.aab480ef35fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181127#discussion_r922613330
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/update-script b/pkgs/development/web/bun/update-script
> @@ -0,0 +1,44 @@
> [...]
> +# vim:ft=bash
> +
> +set -eu -o pipefail
> +
> +LATEST_VERSION=$(curl https://api.github.com/repos/oven-sh/bun/releases/latest | jq .tag_name -r | sed 's;bun-v\([0-9]*\.[0-9]*\.[0-9]*\);\1;g')
> +
> +# nix-instantiate --eval --json -E $(
> +NIX_DIST=$(cat default.nix | awk '

A useless cat boldly going where no nix package has gone before!

Instead of `cat file | awk script` you should simply do `awk -e <expression> file`
