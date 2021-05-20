From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solanum: init
Date: Thu, 20 May 2021 23:49:38 +0000
Message-ID: <123828.rc636545685@nixpkgs.nixlore.dev>
In-Reply-To: <123828.rc636540920@nixpkgs.nixlore.dev>
References: <123828@nixpkgs.nixlore.dev> <123828.rc636540920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123828#discussion_r636545685
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/solanum.nix b/nixos/modules/services/networking/solanum.nix
> @@ -0,0 +1,132 @@
> [...]
> +      systemd.services.solanum = {
> +        description = "Solanum IRC daemon";
> +        wantedBy = [ "multi-user.target" ];
> +        environment = {
> +          BANDB_DBPATH = "${cfg.statedir}/ban.db";
> +        };
> +        serviceConfig = {
> +          ExecStart   = "${solanum}/bin/solanum -foreground -logfile /dev/stdout -configfile ${configFile} -pidfile ${cfg.statedir}/ircd.pid";

We are using charybdis with `-foreground` and `Type=simple` for hackint and it works fine.
