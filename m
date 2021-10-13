From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Wed, 13 Oct 2021 17:06:07 +0000
Message-ID: <135966.rc728279702@nixpkgs.nixlore.dev>
In-Reply-To: <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r728279702
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
> @@ -1,4 +1,23 @@
> [...]
> +cd /tmp
> +curl https://wordpress.org/latest.tar.gz | tar xzf -
> +ls wordpress/wp-content/themes/
> +ls wordpress/wp-content/plugins/
> +cd /etc/nixos/nixpkgs/pkgs/servers/web-apps/wordpress/themes-and-plugins
> +WP_VERSION=5.8 WORKERS=1 wp4nix -t twentynineteen,twentytwenty,twentytwentyone -p akismet,hello-dolly
> +rm *.log
> +curl -O https://git.helsinki.tools/helsinki-systems/wp4nix/-/raw/875ea9d0021888ad55e6c3162660869bbbaa5c19/default.nix

already changed the hash here to branch so this also updates
