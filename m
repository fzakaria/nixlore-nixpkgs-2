From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Wed, 12 Jul 2023 13:52:07 +0000
Message-ID: <201562.rc1261215344@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1256483404@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1256483404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1261215344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
> @@ -0,0 +1,114 @@
> [...]
> +        submodule {
> +          freeformType = attrsOf str;
> +          options = {
> +            database_path = mkOption {
> +              default = stateDirectoryPrefix + "osquery/osquery.db";
> +              description = mdDoc "Path used for the database file.";
> +              type = pathWithPrefix stateDirectoryPrefix;
> +            };

We could also just hardcode the path if we already hide the option.
