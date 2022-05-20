From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Fri, 20 May 2022 09:01:53 +0000
Message-ID: <135966.rc877911566@nixpkgs.nixlore.dev>
In-Reply-To: <135966.rc877499813@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.rc877499813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r877911566
X-GitHub-Login: mohe2015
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

You can use them to find out the officially packaged themes and plugins as they change at least every year with a newly packaged theme.
