From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Thu, 27 Oct 2022 19:16:03 +0000
Message-ID: <191768.rc1007271531@nixpkgs.nixlore.dev>
In-Reply-To: <191768.patch.9f963f36e521@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.patch.9f963f36e521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1007271531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -377,396 +294,958 @@ in {
> [...]
> -        description = lib.mdDoc "Disable user signup / registration.";
> -        default = false;
> -        type = types.bool;
> -      };
> +        default = [];
> +        apply = x: if (builtins.isList x) then map _filter x else x;
> +        type = with types; either (listOf grafanaTypes.dashboardConfig) (submodule {
> +          options.settings = mkOption {

This option does not show up in search.nixos.org which makes migration really hard.
