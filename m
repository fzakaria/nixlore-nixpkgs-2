From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Tue, 04 Apr 2023 14:35:18 +0000
Message-ID: <207194.rc1157353544@nixpkgs.nixlore.dev>
In-Reply-To: <207194.rc1148686216@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.rc1148686216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1157353544
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
> @@ -0,0 +1,472 @@
> [...]
> +        rm -f ${cfg.dataDir}/.env
> +        cp ${configFile} ${cfg.dataDir}/.env
> +        chmod u+w ${cfg.dataDir}/.env
> +        chown ${user}:${group} ${cfg.dataDir}/.env
> +        echo -e '\n' >> ${cfg.dataDir}/.env
> +        cat "$CREDENTIALS_DIRECTORY/env-secrets" >> ${cfg.dataDir}/.env
> +        # Lock settings.
> +        chmod u-w ${cfg.dataDir}/.env

I can get rid of one chmod by using `umask` properly, but we would still need at least one `chmod` to lock the `.env`.
