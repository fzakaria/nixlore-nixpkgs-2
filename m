From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 11 Apr 2021 21:26:03 +0000
Message-ID: <119110.rc611248164@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc611190378@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc611190378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r611248164
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,357 @@
> [...]
> +  # We only want to create a redis and database if we're actually going to connect to it.
> +  redisActuallyCreateLocally = cfg.redis.createLocally && cfg.redis.host == "127.0.0.1";
> +  databaseActuallyCreateLocally = cfg.database.createLocally && cfg.database.host == "/run/postgresql";
> +
> +  settingsFormat = pkgs.formats.yaml {};
> +  configFile = pkgs.writeText  "production.yaml" ''
> +    listen:
> +      port: ${toString cfg.listenHttp}

[YAML is a superset of JSON](https://yaml.org/spec/1.2/spec.html#id2759572) so this should be fine although it looks pretty odd. If it doesn't work then there is probably a bug in peertube
