From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Mon, 27 Mar 2023 00:40:39 +0000
Message-ID: <207194.rc1148686216@nixpkgs.nixlore.dev>
In-Reply-To: <207194.patch.51c5aae874bb@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.patch.51c5aae874bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1148686216
X-GitHub-Login: SuperSandro2000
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

I would remove this chmod back and forth and give it the proper permissions that only the service use or can read it
