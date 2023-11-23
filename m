From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Thu, 23 Nov 2023 17:06:27 +0000
Message-ID: <207758.rc1403612621@nixpkgs.nixlore.dev>
In-Reply-To: <207758.patch.369e18f1c78c@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev> <207758.patch.369e18f1c78c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#discussion_r1403612621
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -124,25 +229,58 @@ in
> [...]
> +            # current deletions
> +            include "${deletionsScript}"
> +            ${concatStringsSep "\n" (mapAttrsToList (_: table: ''
> +              table ${table.family} ${table.name} {
> +                ${table.content}
> +              }
> +            '') enabledTables)}
> +            ${cfg.ruleset}

I have some `define`s in my config like this:
```
  networking.nftables.ruleset = lib.mkBefore ''
    define NET_BLA = 128.0.0.0/19
  '';
```
which break with this change, because the config from `nftables.tables` is inserted here before ruleset.

Not sure if and how we can fix this, just commenting here so you're aware.
