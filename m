From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: optionally support reloading on config changes
Date: Wed, 27 Oct 2021 20:33:47 +0000
Message-ID: <143147.rc737824586@nixpkgs.nixlore.dev>
In-Reply-To: <143147.patch.f12e976aded8@nixpkgs.nixlore.dev>
References: <143147@nixpkgs.nixlore.dev> <143147.patch.f12e976aded8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143147#discussion_r737824586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -928,23 +961,65 @@ in {
> [...]
> +        RemainAfterExit = true;
> +        User = "prometheus";
> +        StateDirectory = cfg.stateDir;
> +        StateDirectoryMode = "0700";
> +        EnvironmentFile = mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
> +        ExecStart = [
> +          "${pkgs.coreutils}/bin/touch '${prometheusYmlOut}'"
> +          "${pkgs.coreutils}/bin/chmod 600 '${prometheusYmlOut}'"

Is that not part of path?
