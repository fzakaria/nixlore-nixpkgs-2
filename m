From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/wordpress: Fix loosing theme and plugin settings on update
Date: Sun, 04 Sep 2022 15:28:59 +0000
Message-ID: <188863.rc962332273@nixpkgs.nixlore.dev>
In-Reply-To: <188863.rc962331894@nixpkgs.nixlore.dev>
References: <188863@nixpkgs.nixlore.dev> <188863.rc962331894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188863#discussion_r962332273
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

I don't think so as there *may* be strings that should not be replaced or that need further action. On the other side the theme that *was* broken in the past doesn't seem to be broken any more and I don't know of any other themes or plugins that are broken (though I didn't use many). So I would expect that most people don't need to take any actions and the search there should return empty results.
