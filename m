From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sachet: init at 0.3.1
Date: Tue, 23 Aug 2022 03:15:14 +0000
Message-ID: <129753.rc952111676@nixpkgs.nixlore.dev>
In-Reply-To: <129753.patch.3ade72d0ef66@nixpkgs.nixlore.dev>
References: <129753@nixpkgs.nixlore.dev> <129753.patch.3ade72d0ef66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129753#discussion_r952111676
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/sachet.nix b/nixos/modules/services/monitoring/prometheus/sachet.nix
> @@ -0,0 +1,92 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.prometheus.sachet;
> +  configFile = pkgs.writeText "sachet.yml" (builtins.toJSON cfg.configuration);
> +
> +  # sachet does not allow parsing of env variables in its configuration file
> +  runScript = pkgs.writeShellScript "run.sh" ''

```suggestion
  runScript = pkgs.writeShellScript "sachet-run" ''
```
