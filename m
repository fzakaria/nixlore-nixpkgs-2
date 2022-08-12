From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dolibarr
Date: Fri, 12 Aug 2022 16:24:51 +0000
Message-ID: <185258.rc944626374@nixpkgs.nixlore.dev>
In-Reply-To: <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev> <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258#discussion_r944626374
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr/default.nix b/nixos/modules/services/web-apps/dolibarr/default.nix
> @@ -0,0 +1,237 @@
> [...]
> +      chmod -R 0700 /var/lib/${app}
> +
> +      # Setup config file
> +      tmp_hash=$(mktemp)
> +      head -n 100 /dev/random| md5sum | cut -d' ' -f1 > $tmp_hash
> +      [ ! -f /etc/${app}/conf.php ] && \
> +        echo ${escapeShellArg initConfig}  > /etc/${app}/conf.php && \
> +        ${pkgs.replace-secret}/bin/replace-secret '${passwordPlaceholder}' '${cfg.initialDbPasswordFile}' /etc/${app}/conf.php && \

No `cfg.initialDbPasswordFile != null` guard same as above? Any reason why?
