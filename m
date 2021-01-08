From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pomerium: init at 0.13.3
Date: Fri, 08 Jan 2021 12:45:19 +0000
Message-ID: <108745.rc553923190@nixpkgs.nixlore.dev>
In-Reply-To: <108745.patch.309e836c3348@nixpkgs.nixlore.dev>
References: <108745@nixpkgs.nixlore.dev> <108745.patch.309e836c3348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108745#discussion_r553923190
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/pomerium.nix b/nixos/modules/services/web-servers/pomerium.nix
> @@ -0,0 +1,665 @@
> [...]
> +    };
> +  };
> +
> +  config = let
> +    cfg = config.services.pomerium;
> +    cfgFile = if cfg.configFile != null then cfg.configFile else (pkgs.writeText "pomerium.yaml" (generators.toYAML {} cfg.config));
> +  in mkIf cfg.enable {
> +    systemd.services.pomerium = {

With the current state of the [systemd unit provided by upstream](https://github.com/pomerium/pomerium/blob/master/ospkg/pomerium.service) I think they could **really** use your help. Maybe you could write a PR to improve their unit.

Aside from helping out upstream, this would provide peer review from actual `pomerium` developers on your `systemd` hardening. Presumably no one knows this software better than the upstream developers.
