From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Tue, 06 Sep 2022 22:06:10 +0000
Message-ID: <189807.rc964215353@nixpkgs.nixlore.dev>
In-Reply-To: <189807.rc964191270@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.rc964191270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r964215353
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/uptime-kuma.nix b/nixos/modules/services/monitoring/uptime-kuma.nix
> @@ -0,0 +1,110 @@
> [...]
> +          cp ${cfg.package}/db/kuma.db ${cfg.dataDir}/kuma.db
> +          chmod 740 ${cfg.dataDir}/kuma.db
> +        fi
> +      '';
> +      serviceConfig = {
> +        Type = "simple";
> +        Environment = [ "DATA_DIR=${cfg.dataDir}" ]
> +          ++ settingsToEnv cfg.settings;

Yes! Thanks
