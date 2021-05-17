From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-xmpp-alerts: 0.4.2 -> 0.5.1; apply RFC 42
Date: Mon, 17 May 2021 15:18:05 +0000
Message-ID: <100274.rc633625437@nixpkgs.nixlore.dev>
In-Reply-To: <100274.patch.03c092579a32@nixpkgs.nixlore.dev>
References: <100274@nixpkgs.nixlore.dev> <100274.patch.03c092579a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100274#discussion_r633625437
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/xmpp-alerts.nix b/nixos/modules/services/monitoring/prometheus/xmpp-alerts.nix
> @@ -4,21 +4,23 @@ with lib;
>  
>  let
>    cfg = config.services.prometheus.xmpp-alerts;
> -
> -  configFile = pkgs.writeText "prometheus-xmpp-alerts.yml" (builtins.toJSON cfg.configuration);
> -
> +  settingsFormat = pkgs.formats.yaml {};
> +  configFile = settingsFormat.generate "prometheus-xmpp-alerts.yml" cfg.configuration;

```suggestion
  configFile = settingsFormat.generate "prometheus-xmpp-alerts.yml" cfg.settings;
```
