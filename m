From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Fri, 24 Nov 2023 10:14:22 +0000
Message-ID: <207758.rc1404180703@nixpkgs.nixlore.dev>
In-Reply-To: <207758.rc1403612621@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev> <207758.rc1403612621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#discussion_r1404180703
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

Not sure what the proper type would be for `define` tbh. Something like `attrsOf str` can work, but that doesn't allow for any merging, e.g. of lists/sets. Moving `rulset` up modifies the behavior from what's on master after this, but maybe it's closer to before? I'll see if I can find the time to run some tests.
