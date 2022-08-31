From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/wordpress: Fix loosing theme and plugin settings on update
Date: Wed, 31 Aug 2022 23:09:46 +0000
Message-ID: <188863.rc960093262@nixpkgs.nixlore.dev>
In-Reply-To: <188863.patch.58a4f0b116a9@nixpkgs.nixlore.dev>
References: <188863@nixpkgs.nixlore.dev> <188863.patch.58a4f0b116a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188863#discussion_r960093262
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -148,6 +148,24 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
> [...]
>  Use `configure.packages` instead.
>  
> +- The WordPress module now stores themes and plugins in a directory name without appending the current version. This avoids loosing settings when upgrading themes and plugins as some of them use the directory name to store the settings in the database. This needs manual intervention in case of using such a broken plugin or theme which is rare.
> +  ```bash
> +  nix-shell -p wp-cli
> +  cat /etc/httpd/httpd.conf  | grep "\-wordpress-"
> +  cd /nix/store/xxx-wordpress-xxx/share/wordpress
> +  sudo -u wordpress wp maintenance-mode activate

this command seems to be a no-op which is probably a bug in wp-cli. I don't think though that it is super important to enable maintenance mode and the status command below also informs you that it failed.
