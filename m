From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] DRAFT: netbox: init at 3.0.7
Date: Sun, 13 Mar 2022 23:54:57 +0000
Message-ID: <164057.rc825523158@nixpkgs.nixlore.dev>
In-Reply-To: <164057.patch.9492a3d63149@nixpkgs.nixlore.dev>
References: <164057@nixpkgs.nixlore.dev> <164057.patch.9492a3d63149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164057#discussion_r825523158
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -0,0 +1,249 @@
> [...]
> +        ];
> +        unitConfig = {
> +          RequiresMountsFor = "${cfg.secretFile}";
> +        };
> +        script = ''
> +          if [ ! -f "${cfg.secretFile}" ]; then
> +            ./generate_secret_key.py > "${cfg.secretFile}"
> +          fi

Secret key generation might be worth thinking about.
