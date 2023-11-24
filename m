From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Fri, 24 Nov 2023 00:08:20 +0000
Message-ID: <207758.rc1403795746@nixpkgs.nixlore.dev>
In-Reply-To: <207758.rc1403612621@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev> <207758.rc1403612621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#discussion_r1403795746
X-GitHub-Login: mkg20001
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

We can either move cfg.ruleset up and/or introduce properly typed  `nftables.define.<key>`
