From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Thu, 06 Oct 2022 00:48:40 +0000
Message-ID: <191922.rc988461011@nixpkgs.nixlore.dev>
In-Reply-To: <191922.patch.8d5a404437ab@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.patch.8d5a404437ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r988461011
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/karma.nix b/nixos/modules/services/monitoring/karma.nix
> @@ -0,0 +1,179 @@
> [...]
> +    systemd.services.karma = {
> +      description = "Alert dashboard for Prometheus Alertmanager";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        DynamicUser = true;
> +        Restart = "on-failure";
> +        EnvironmentFile = "${pkgs.writeText "karma-env.conf" (generators.toKeyValue { } cfg.environment)}";

```suggestion
        Environment = cfg.environment;
```
