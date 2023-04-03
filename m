From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki: add support for postgresql
Date: Mon, 03 Apr 2023 20:22:42 +0000
Message-ID: <224495.rc1156422790@nixpkgs.nixlore.dev>
In-Reply-To: <224495.rc1156385429@nixpkgs.nixlore.dev>
References: <224495@nixpkgs.nixlore.dev> <224495.rc1156385429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224495#discussion_r1156422790
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -431,8 +455,10 @@ in
>      systemd.services.mediawiki-init = {
>        wantedBy = [ "multi-user.target" ];
>        before = [ "phpfpm-mediawiki.service" ];
> -      after = optional cfg.database.createLocally "mysql.service";
> +      after = optional (cfg.database.type == "mysql" && cfg.database.createLocally) "mysql.service"
> +              ++ optional (cfg.database.type == "postgres" && cfg.database.createLocally) "postgresql.service";
>        script = ''
> +        set -x

Nope.
