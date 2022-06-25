From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sat, 25 Jun 2022 18:49:10 +0000
Message-ID: <175919.rc906713247@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r906713247
X-GitHub-Login: SuperSandro2000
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

```suggestion
  environment = {
    PYTHONPATH = pkg.pythonPath;
    STATIC_ROOT = cfg.dataDir + "/static";
    DB_NAME = "${cfg.dataDir}/healthchecks.sqlite";
    ALLOWED_HOSTS = lib.concatStringsSep "," cfg.settings.ALLOWED_HOSTS;
    DEBUG = boolToPython cfg.settings.DEBUG;
    REGISTRATION_OPEN = boolToPython cfg.settings.REGISTRATION_OPEN;
  } // cfg.settings;
```

I am not sure if we want to people to overwrite those settings or not.
