From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-sql-exporter: init at 0.3.0
Date: Tue, 04 Aug 2020 19:12:07 +0000
Message-ID: <94673.rc465270028@nixpkgs.nixlore.dev>
In-Reply-To: <94673.patch.d447c2413cba@nixpkgs.nixlore.dev>
References: <94673@nixpkgs.nixlore.dev> <94673.patch.d447c2413cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94673#discussion_r465270028
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/sql.nix b/nixos/modules/services/monitoring/prometheus/exporters/sql.nix
> @@ -0,0 +1,28 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.prometheus.exporters.sql;
> +in
> +{
> +  extraOpts = {
> +    configFile = lib.mkOption {
> +      type = with types; nullOr path;

Not sure if this should be made required, i.e. simply `path`. In the future the module might get extended with yaml generation via Nix configuration, then we would need `nullOr path` anyway. But going from `path` to `nullOr path` seems to be a non-breaking change.
