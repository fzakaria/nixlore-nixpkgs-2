From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterspades: init at 0.1.5
Date: Thu, 13 Jul 2023 20:35:07 +0000
Message-ID: <228973.rc1263030209@nixpkgs.nixlore.dev>
In-Reply-To: <228973.patch.f5738361a8d0@nixpkgs.nixlore.dev>
References: <228973@nixpkgs.nixlore.dev> <228973.patch.f5738361a8d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228973#discussion_r1263030209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/betterspades/update.sh b/pkgs/games/betterspades/update.sh
> @@ -0,0 +1,97 @@
> [...]
> +#!nix-shell -i bash -p curl gnugrep gnused jq
> +
> +set -x -eu -o pipefail
> +
> +cd $(dirname "${BASH_SOURCE[0]}")
> +
> +get_last_commit(){
> +    curl -sL "https://api.github.com/repos/$1/$2/commits/$3" | jq -r .sha

This needs optionally to take a GITHUB_TOKEN especially if we do so many api calls or otherwise people get quickly rate limited
