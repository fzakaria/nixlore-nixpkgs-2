From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sun, 12 Jun 2022 13:16:48 +0000
Message-ID: <175919.rc895173381@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r895173381
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -0,0 +1,185 @@
> [...]
> +    PYTHONPATH = pkg.pythonPath;
> +    STATIC_ROOT = cfg.dataDir + "/static";
> +    SECRET_KEY_FILE = cfg.secretKeyFile;
> +    DB_NAME = "${cfg.dataDir}/healthchecks.sqlite";
> +    ALLOWED_HOSTS = lib.concatStringsSep "," cfg.allowedHosts;
> +    DEBUG = boolToPython cfg.debug;
> +    REGISTRATION_OPEN = boolToPython cfg.registrationOpen;
> +  } // cfg.settings;

This makes me think you want a set of [freeform](https://nixos.org/manual/nixos/stable/index.html#sec-freeform-modules) module options instead.
