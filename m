From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Thu, 19 May 2022 20:12:55 +0000
Message-ID: <135966.rc877501208@nixpkgs.nixlore.dev>
In-Reply-To: <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r877501208
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/update.sh b/pkgs/servers/web-apps/wordpress/update.sh
> @@ -0,0 +1,17 @@
> [...]
> +
> +# cd /tmp
> +# curl https://wordpress.org/latest.tar.gz | tar xzf -
> +# ls wordpress/wp-content/themes/  # update the command below with that
> +# ls wordpress/wp-content/plugins/ # update the command below with that
> +
> +cd pkgs/servers/web-apps/wordpress/themes-and-plugins
> +WP_VERSION=5.8 WORKERS=1 wp4nix -t twentynineteen,twentytwenty,twentytwentyone -p akismet,hello-dolly

Is it correct that the version string is hardcoded here?
