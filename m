From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Fri, 07 Jul 2023 21:10:06 +0000
Message-ID: <201562.rc1256483404@nixpkgs.nixlore.dev>
In-Reply-To: <201562.patch.da65d1dd20ab@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.patch.da65d1dd20ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1256483404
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

Do we even need a setting for this? In nixos most if not all data of system services should be under /var/lib
