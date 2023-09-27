From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Wed, 27 Sep 2023 11:23:34 +0000
Message-ID: <256407.rc1338457453@nixpkgs.nixlore.dev>
In-Reply-To: <256407.rc1333817880@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev> <256407.rc1333817880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#discussion_r1338457453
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

> Key/value pairs within tables are not guaranteed to be in any specific order.

Hmm, reading the standard now, this seems to refer to the keys inside a table, i.e.

```toml
[foo]
bar = 1
baz = 2
```

where `bar`/`baz` are not guaranteed to be in a specific order.
