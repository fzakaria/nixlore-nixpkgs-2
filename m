From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Fri, 20 May 2022 09:02:44 +0000
Message-ID: <135966.rc877912362@nixpkgs.nixlore.dev>
In-Reply-To: <135966.rc877501208@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.rc877501208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r877912362
X-GitHub-Login: mohe2015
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

Not really but I I think you don't need to update it that often (I actually don't know exactly what it influences) and I think we can just update it with package updates. Inferring it from the .nix file is probably too complicated.
