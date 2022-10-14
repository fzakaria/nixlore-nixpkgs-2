From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Fri, 14 Oct 2022 18:37:29 +0000
Message-ID: <191768.rc996036191@nixpkgs.nixlore.dev>
In-Reply-To: <191768.patch.9f963f36e521@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.patch.9f963f36e521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r996036191
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -93,18 +37,31 @@ let
>  
>    notifierFile = pkgs.writeText "notifier.yaml" (builtins.toJSON notifierConfiguration);
>  
> +  rulesFile = if (cfg.provision.alerting.rules.path == null) then settingsFormat.generate "rules.yaml" cfg.provision.alerting.rules.settings else cfg.provision.alerting.rules.path;
> +  contactPointsFile = if (cfg.provision.alerting.contactPoints.path == null) then settingsFormat.generate "contactPoints.yaml" cfg.provision.alerting.contactPoints.settings else cfg.provision.alerting.contactPoints.path;
> +  policiesFile = if (cfg.provision.alerting.policies.path == null) then settingsFormat.generate "policies.yaml" cfg.provision.alerting.policies.settings else cfg.provision.alerting.policies.path;
> +  templatesFile = if (cfg.provision.alerting.templates.path == null) then settingsFormat.generate "templates.yaml" cfg.provision.alerting.templates.settings else cfg.provision.alerting.templates.path;
> +  muteTimingsFile = if (cfg.provision.alerting.muteTimings.path == null) then settingsFormat.generate "muteTimings.yaml" cfg.provision.alerting.muteTimings.settings else cfg.provision.alerting.muteTimings.path;

Can you split these conditions over multiple lines or abstract the behavior away into a function, e.g.

```nix
x: if cfg.provision.alerting.${x}.path == null
  then settingsFormat.generate "${x.yaml}" cfg.provision.alerting.${x}.settings
  else cfg.provision.alerting.${x}.path
```

(not tested).
