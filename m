From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: init
Date: Sun, 25 Apr 2021 16:38:33 +0000
Message-ID: <120568.rc619842552@nixpkgs.nixlore.dev>
In-Reply-To: <120568.rc619768069@nixpkgs.nixlore.dev>
References: <120568@nixpkgs.nixlore.dev> <120568.rc619768069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120568#discussion_r619842552
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +    confFile = mkOption {
> +      default = "/etc/AdGuardHome.yaml";
> +      type = path;
> +      description = ''
> +        Path to the config file.
> +      '';
> +    };

I think having a non-mutable config file will not work well for this service. Management via the webui does not work and the config file is migrated automatically between schema versions on some application updates.

Maybe it would be better, as it is mutable, to store the config file in the work dir by default? Anyone who really wants to try for a stateless config can then override `confFile` and use `environment.etc`.
