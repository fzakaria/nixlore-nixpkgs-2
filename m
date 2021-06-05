From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soju: add module
Date: Sat, 05 Jun 2021 10:11:07 +0000
Message-ID: <125687.rc645972198@nixpkgs.nixlore.dev>
In-Reply-To: <125687.rc645914006@nixpkgs.nixlore.dev>
References: <125687@nixpkgs.nixlore.dev> <125687.rc645914006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125687#discussion_r645972198
X-GitHub-Login: malte-v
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

Good point. I was just naively copying all of soju's options. How about we just make this non-configurable? I can't imagine a use case for changing the database path.
