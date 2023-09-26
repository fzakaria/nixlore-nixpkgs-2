From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Tue, 26 Sep 2023 21:51:16 +0000
Message-ID: <256407.rc1337818295@nixpkgs.nixlore.dev>
In-Reply-To: <256407.rc1333817880@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev> <256407.rc1333817880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#discussion_r1337818295
X-GitHub-Login: Ma27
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

Fair, that's indeed clearer, updated the code accordingly.
