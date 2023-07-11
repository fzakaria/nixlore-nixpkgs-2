From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Tue, 11 Jul 2023 17:29:18 +0000
Message-ID: <201562.rc1260057917@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1256483404@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1256483404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1260057917
X-GitHub-Login: nlewo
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

I also don't think it useful. However, we should keep this option as they are required in the flag file. I could however set them as `readOnly`.
