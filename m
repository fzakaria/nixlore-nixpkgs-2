From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: replace initialDatabases, ensureDatabases, and ensureUsers options with activationScripts option
Date: Mon, 21 Dec 2020 20:58:12 +0000
Message-ID: <107342.rc546926162@nixpkgs.nixlore.dev>
In-Reply-To: <107342.patch.5bd2aae0d31a@nixpkgs.nixlore.dev>
References: <107342@nixpkgs.nixlore.dev> <107342.patch.5bd2aae0d31a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107342#discussion_r546926162
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -458,63 +452,41 @@ in
> [...]
>  
> +    systemd.services.mysql-activation-scripts = {
> +      description = "Run MySQL-specific NixOS activation";
> +      after = [ "mysql.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = mkMerge [
> +        commonServiceConfig

This would mean that it would run in the same environment as the MySQL service (eg. same user/group, restricted system, etc...), so if you want to populate the database based on state data in another application with another user, you need to either override these options (which will then affect *all* activation scripts) or use a separate systemd service anyway.
