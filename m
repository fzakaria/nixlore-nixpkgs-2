From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: replace initialDatabases, ensureDatabases, and ensureUsers options with activationScripts option
Date: Mon, 21 Dec 2020 21:41:39 +0000
Message-ID: <107342.rc546943764@nixpkgs.nixlore.dev>
In-Reply-To: <107342.rc546927395@nixpkgs.nixlore.dev>
References: <107342@nixpkgs.nixlore.dev> <107342.rc546927395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107342#discussion_r546943764
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -458,63 +452,41 @@ in
> [...]
> +
> +      serviceConfig = mkMerge [
> +        commonServiceConfig
> +        {
> +          Type = "oneshot";
> +          RemainAfterExit = true;
> +          SyslogIdentifier = "mysql-activation-scripts";
> +          ExecStart = pkgs.writeScript "mysql-activation-scripts.sh" cfg.activationScripts.script;

I believe this was added because `script` doesn't allow `trap` error handling, or something along those lines.
