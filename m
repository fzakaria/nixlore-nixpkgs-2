From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Wed, 21 Sep 2022 00:50:11 +0000
Message-ID: <189807.rc975922231@nixpkgs.nixlore.dev>
In-Reply-To: <189807.patch.7c7a98c22093@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.patch.7c7a98c22093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r975922231
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/uptime-kuma.nix b/nixos/modules/services/monitoring/uptime-kuma.nix
> @@ -0,0 +1,108 @@
> [...]
> +        if [ ! -f ${cfg.dataDir}/kuma.db ]; then
> +          cp ${cfg.package}/db/kuma.db ${cfg.dataDir}/kuma.db
> +          chmod 740 ${cfg.dataDir}/kuma.db
> +        fi
> +      '';
> +      serviceConfig = {
> +        Type = "simple";
> +        Environment = [ "DATA_DIR=${cfg.dataDir}" ];

I would add this to `services.uptime-kuma.settings` like so:

```
  config = mkIf cfg.enable {
    services.uptime-kuma.settings = {
      DATA_DIR = cfg.dataDir;
    };
  };
```

This has the advantage that the user can overwrite it if absolutely need be (with `mkForce`) and if the user attempts to set this value they will see an error letting them know it is already set.
