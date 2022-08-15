From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sachet: init at 0.3.1
Date: Mon, 15 Aug 2022 15:22:39 +0000
Message-ID: <129753.rc945868959@nixpkgs.nixlore.dev>
In-Reply-To: <129753.patch.3ade72d0ef66@nixpkgs.nixlore.dev>
References: <129753@nixpkgs.nixlore.dev> <129753.patch.3ade72d0ef66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129753#discussion_r945868959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/sachet.nix b/nixos/modules/services/monitoring/prometheus/sachet.nix
> @@ -0,0 +1,86 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.prometheus.sachet;
> +  configFile = pkgs.writeText "sachet.yml" (builtins.toJSON cfg.configuration);
> +
> +  # sachet does not allow parsing of environment variables in its configuration
> +  # file, so let's homebrew our own!

```suggestion
  # sachet does not allow parsing of environment variables in its configuration file
```
