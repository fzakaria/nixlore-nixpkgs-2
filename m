From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Fri, 28 Oct 2022 06:40:44 +0000
Message-ID: <191768.rc1007699750@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc1007271531@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc1007271531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1007699750
X-GitHub-Login: Ma27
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

That's basically what we discussed in https://github.com/NixOS/nixpkgs/pull/191768#discussion_r996046467.

Don't have a strong opinion whether this should be fixed in the module-system or whether we should just drop the either and force the submodule here. (If I had to guess I'd say that `mkRenamedOptionModule` doesn't work here because one is a sub-option of another option, but we could probably create a custom `submodule`-type which throws a more intuitive warning when a list is used for `dashboards`/`datasources`).
