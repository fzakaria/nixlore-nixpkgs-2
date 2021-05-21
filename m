From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solanum: init
Date: Fri, 21 May 2021 05:44:20 +0000
Message-ID: <123828.rc636650250@nixpkgs.nixlore.dev>
In-Reply-To: <123828.rc636540920@nixpkgs.nixlore.dev>
References: <123828@nixpkgs.nixlore.dev> <123828.rc636540920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123828#discussion_r636650250
X-GitHub-Login: lassulus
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

although the pidfile is not necessary, it warns on startup if not able to write to it. (the default location is inside /nix/store)
