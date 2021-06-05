From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soju: add module
Date: Sat, 05 Jun 2021 00:27:17 +0000
Message-ID: <125687.rc645914006@nixpkgs.nixlore.dev>
In-Reply-To: <125687.patch.f4f2057a7650@nixpkgs.nixlore.dev>
References: <125687@nixpkgs.nixlore.dev> <125687.patch.f4f2057a7650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125687#discussion_r645914006
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -0,0 +1,126 @@
> [...]
> +  logCfg = optionalString (cfg.logDirectory != null)
> +    "log fs ${cfg.logDirectory}";
> +
> +  configFile = pkgs.writeText "soju.conf" ''
> +    ${listenCfg}
> +    hostname ${cfg.hostName}
> +    ${tlsCfg}
> +    db sqlite3 ${cfg.databasePath}

Presumably this service will crash immediately after it starts if the sysadmin provides any value outside of `/var/lib/soju` for `databasePath`.

You might consider renaming `databasePath` to `stateDir`, setting a default to `/var/lib/soju`, and then conditionally provisioning the directory via `StateDirectory` (as you do below) depending on whether the default value is set or not.

Check out [this](https://github.com/NixOS/nixpkgs/pull/93001) PR to see more specifically what I mean.
