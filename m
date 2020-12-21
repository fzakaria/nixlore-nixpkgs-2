From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: replace initialDatabases, ensureDatabases, and ensureUsers options with activationScripts option
Date: Mon, 21 Dec 2020 21:40:58 +0000
Message-ID: <107342.rc546943522@nixpkgs.nixlore.dev>
In-Reply-To: <107342.rc546926162@nixpkgs.nixlore.dev>
References: <107342@nixpkgs.nixlore.dev> <107342.rc546926162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107342#discussion_r546943522
X-GitHub-Login: aanderse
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

If the script runs as any user othere than `mysql` database permissions would not exist to create databases, etc... You **always** want an `activationScript` to run as `mysql`, never as another user.
