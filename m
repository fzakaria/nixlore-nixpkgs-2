From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sun, 26 Jun 2022 09:14:34 +0000
Message-ID: <175919.rc906782851@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc906713247@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc906713247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r906782851
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -0,0 +1,202 @@
> [...]
> +  environment = cfg.settings // {
> +    PYTHONPATH = pkg.pythonPath;
> +    STATIC_ROOT = cfg.dataDir + "/static";
> +    DB_NAME = "${cfg.dataDir}/healthchecks.sqlite";
> +    ALLOWED_HOSTS = lib.concatStringsSep "," cfg.settings.ALLOWED_HOSTS;
> +    DEBUG = boolToPython cfg.settings.DEBUG;
> +    REGISTRATION_OPEN = boolToPython cfg.settings.REGISTRATION_OPEN;
> +  };

I've applied the suggestion, cfg.settings overrides environment now.

The problem before was that i.e. settings.DEBUG (a boolean) would have overridden environment.DEBUG (a python string containing said boolean). 
I believe I solved that by using mkOptions `apply` for ALLOWED_HOSTS, DEBUG & REGISTRATION_OPEN.
