From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: remove services.prometheus.environmentFile
Date: Sun, 07 Nov 2021 19:11:38 +0000
Message-ID: <144984.rc744302612@nixpkgs.nixlore.dev>
In-Reply-To: <144984.rc744293191@nixpkgs.nixlore.dev>
References: <144984@nixpkgs.nixlore.dev> <144984.rc744293191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144984#discussion_r744302612
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -1830,40 +1778,26 @@ in
> [...]
>        serviceConfig = {
>          ExecStart = "${cfg.package}/bin/prometheus" +
>            optionalString (length cmdlineArgs != 0) (" \\\n  " +
>              concatStringsSep " \\\n  " cmdlineArgs);
>          ExecReload = mkIf cfg.enableReload "+${reload}/bin/reload-prometheus";
>          User = "prometheus";
>          Restart = "always";
> -        EnvironmentFile = mkIf (cfg.environmentFile != null && !cfg.enableReload) [ cfg.environmentFile ];

Since this is causing issues (https://github.com/NixOS/nixpkgs/issues/126083, https://github.com/NixOS/nixpkgs/pull/127889#issuecomment-869185960) and since there's now an alternative I think it's better to go without a deprecation cycle. I did now add a `mkRemovedOptionModule` so that users get a helpful error message when they define `services.prometheus.environmentFile`.
