From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: remove services.prometheus.environmentFile
Date: Sun, 07 Nov 2021 17:53:09 +0000
Message-ID: <144984.rc744293367@nixpkgs.nixlore.dev>
In-Reply-To: <144984.patch.7f7780daa55e@nixpkgs.nixlore.dev>
References: <144984@nixpkgs.nixlore.dev> <144984.patch.7f7780daa55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144984#discussion_r744293367
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -76,8 +69,8 @@ let
>      "--storage.tsdb.path=${workingDir}/data/"
>      "--config.file=${
>        if cfg.enableReload
> -      then prometheusYmlOut
> -      else "/run/prometheus/prometheus-substituted.yaml"
> +      then "/etc/prometheus/prometheus.yaml"

Also how does the new secrets work? Can we add documentation for this?
