From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Mon, 05 Sep 2022 13:22:02 +0000
Message-ID: <189807.rc962903762@nixpkgs.nixlore.dev>
In-Reply-To: <189807.patch.7c7a98c22093@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.patch.7c7a98c22093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r962903762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/uptime-kuma.nix b/nixos/modules/services/monitoring/uptime-kuma.nix
> @@ -0,0 +1,111 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      # Database template has to be copied manually to set the right permissions
> +      preStart = ''
> +        if [ ! -f ${cfg.dataDir}/kuma.db ]
> +        then
> +          cp ${pkgs.uptime-kuma}/db/kuma.db ${cfg.dataDir}/kuma.db
> +        fi
> +        chmod 740 ${cfg.dataDir}/kuma.db

```suggestion
        if [ ! -f ${cfg.dataDir}/kuma.db ]; then
          cp ${cfg.package}/db/kuma.db ${cfg.dataDir}/kuma.db
          chmod 740 ${cfg.dataDir}/kuma.db
        fi
```
