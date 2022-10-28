From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Fri, 28 Oct 2022 06:55:46 +0000
Message-ID: <191768.rc1007712535@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc1007271531@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc1007271531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1007712535
X-GitHub-Login: KFearsoff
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

I wonder how specific of an issue it is to `either`, exactly. Is it possible to use `oneOf` here instead?
I still don't exactly see a different data type here, unfortunately. Is there an existing issue for the `either` problem?
