From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Mon, 04 Apr 2022 17:35:51 +0000
Message-ID: <166894.rc841986354@nixpkgs.nixlore.dev>
In-Reply-To: <166894.rc841126283@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.rc841126283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r841986354
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/envoy.nix b/nixos/modules/services/networking/envoy.nix
> @@ -0,0 +1,76 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.envoy ];
> +    users.groups._envoy = { };
> +    users.users._envoy = {
> +      description = "Envoy service user";
> +      group = "_envoy";
> +      isSystemUser = true;
> +    };

systemd automatically chowns a number of directories configurable in the unit on startup for DynamicUser services:

```
Table 2. Automatic directory creation and environment variables
┌────────────────────────┬─────────────────────────────┬───────────────────────────┬──────────────────────────┐
│Directory               │ Below path for system units │ Below path for user units │ Environment variable set │
├────────────────────────┼─────────────────────────────┼───────────────────────────┼──────────────────────────┤
│RuntimeDirectory=       │ /run/                       │ $XDG_RUNTIME_DIR          │ $RUNTIME_DIRECTORY       │
├────────────────────────┼─────────────────────────────┼───────────────────────────┼──────────────────────────┤
│StateDirectory=         │ /var/lib/                   │ $XDG_CONFIG_HOME          │ $STATE_DIRECTORY         │
├────────────────────────┼─────────────────────────────┼───────────────────────────┼──────────────────────────┤
│CacheDirectory=         │ /var/cache/                 │ $XDG_CACHE_HOME           │ $CACHE_DIRECTORY         │
├────────────────────────┼─────────────────────────────┼───────────────────────────┼──────────────────────────┤
│LogsDirectory=          │ /var/log/                   │ $XDG_CONFIG_HOME/log/     │ $LOGS_DIRECTORY          │
├────────────────────────┼─────────────────────────────┼───────────────────────────┼──────────────────────────┤
│ConfigurationDirectory= │ /etc/                       │ $XDG_CONFIG_HOME          │ $CONFIGURATION_DIRECTORY │
└────────────────────────┴─────────────────────────────┴───────────────────────────┴──────────────────────────┘
```

so if you put your logs into `LogsDirectory` and your cache into `CacheDirectory` it's totally possible to do both of these things.
