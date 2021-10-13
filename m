From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Wed, 13 Oct 2021 17:04:53 +0000
Message-ID: <135966.rc728278169@nixpkgs.nixlore.dev>
In-Reply-To: <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r728278169
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
> @@ -1,4 +1,23 @@
> [...]
> +/*
> +nix shell .#wp4nix
> +cd /tmp
> +curl https://wordpress.org/latest.tar.gz | tar xzf -
> +ls wordpress/wp-content/themes/
> +ls wordpress/wp-content/plugins/
> +cd /etc/nixos/nixpkgs/pkgs/servers/web-apps/wordpress/themes-and-plugins
> +WP_VERSION=5.8 WORKERS=1 wp4nix -t twentynineteen,twentytwenty,twentytwentyone -p akismet,hello-dolly

this line needs to be in an update script
