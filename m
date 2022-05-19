From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Thu, 19 May 2022 20:10:57 +0000
Message-ID: <135966.rc877499813@nixpkgs.nixlore.dev>
In-Reply-To: <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r877499813
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/update.sh b/pkgs/servers/web-apps/wordpress/update.sh
> @@ -0,0 +1,17 @@
> [...]
> +#!nix-shell -i bash -p common-updater-scripts jq wp4nix
> +
> +set -eu -o pipefail
> +
> +version=$(curl --globoff "https://api.wordpress.org/core/version-check/1.7/" | jq -r '.offers[0].version')
> +update-source-version wordpress $version
> +
> +# cd /tmp

Are these comments still relevant?
