From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/wordpress: Fix loosing theme and plugin settings on update
Date: Wed, 31 Aug 2022 23:10:54 +0000
Message-ID: <188863.rc960093776@nixpkgs.nixlore.dev>
In-Reply-To: <188863.patch.58a4f0b116a9@nixpkgs.nixlore.dev>
References: <188863@nixpkgs.nixlore.dev> <188863.patch.58a4f0b116a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188863#discussion_r960093776
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -148,6 +148,24 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
> [...]
> +- The WordPress module now stores themes and plugins in a directory name without appending the current version. This avoids loosing settings when upgrading themes and plugins as some of them use the directory name to store the settings in the database. This needs manual intervention in case of using such a broken plugin or theme which is rare.
> +  ```bash
> +  nix-shell -p wp-cli
> +  cat /etc/httpd/httpd.conf  | grep "\-wordpress-"
> +  cd /nix/store/xxx-wordpress-xxx/share/wordpress
> +  sudo -u wordpress wp maintenance-mode activate
> +  sudo -u wordpress wp maintenance-mode status
> +  sudo -u wordpress wp db export

This command also crashes with a weird error on NixOS currently. As you realize this you probably just backup using builtin database backup tools but as this is highly dependent on the exact database settings I don't think it is useful to provide another command here. Also I hope this gets fixed in wp-cli soon.
