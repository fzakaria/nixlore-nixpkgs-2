From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dolibarr
Date: Sun, 04 Sep 2022 16:36:16 +0000
Message-ID: <185258.rc962340353@nixpkgs.nixlore.dev>
In-Reply-To: <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev> <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962340353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr/default.nix b/nixos/modules/services/web-apps/dolibarr/default.nix
> @@ -0,0 +1,237 @@
> [...]
> +      chown -R ${app}:${app} /var/lib/${app}
> +      chmod -R 0700 /var/lib/${app}
> +
> +      # Setup config file
> +      tmp_hash=$(mktemp)
> +      head -n 100 /dev/random| md5sum | cut -d' ' -f1 > $tmp_hash
> +      [ ! -f /etc/${app}/conf.php ] && \
> +        echo ${escapeShellArg initConfig}  > /etc/${app}/conf.php && \

Why are we not copying this file?
