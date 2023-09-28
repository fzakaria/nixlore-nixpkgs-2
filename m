From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Thu, 28 Sep 2023 01:24:18 +0000
Message-ID: <256407.rc1339404253@nixpkgs.nixlore.dev>
In-Reply-To: <256407.rc1333817880@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev> <256407.rc1333817880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#discussion_r1339404253
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
> @@ -28,9 +55,35 @@ in {
> [...]
> -      };
> +        options.priority = mkOption {
> +          type = types.int;
> +          default = modules.defaultOrderPriority;
> +          description = mdDoc ''
> +            In `rust-motd`, the order of the sections in TOML correlates to the order
> +            of the items displayed in the resulting `motd`. Attributes in Nix are
> +            ordered alphabetically, e.g. `banner` would always be before `uptime`.

Oh and in this case it's the order of tables themselves, yeah I didn't see anything about that in the specification. I'd still use the same reasoning though, the order of tables shouldn't have an influence.
