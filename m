From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: Remove duplicate plugins and add service script error handling
Date: Mon, 07 Jun 2021 07:23:16 +0000
Message-ID: <125703.rc646332246@nixpkgs.nixlore.dev>
In-Reply-To: <125703.rc646112198@nixpkgs.nixlore.dev>
References: <125703@nixpkgs.nixlore.dev> <125703.rc646112198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125703#discussion_r646332246
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -337,11 +337,13 @@ in {
> [...]
>      };
> +
>      declarativePlugins = mkOption {
>        type = with types; nullOr (listOf path);
>        default = null;
>        description = "If non-null, then a list of packages containing Grafana plugins to install. If set, plugins cannot be manually installed.";
>        example = literalExample "with pkgs.grafanaPlugins; [ grafana-piechart-panel ]";
> +      apply = x: if isList x then lib.unique x else x;

Added a comment. I hope it's readable enough. :)
