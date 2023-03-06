From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 06 Mar 2023 23:01:27 +0000
Message-ID: <193679.rc1127139016@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1126884819@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1126884819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1127139016
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/nwaku.nix b/nixos/modules/services/security/nwaku.nix
> @@ -0,0 +1,318 @@
> [...]
> +        };
> +
> +        nodekey = mkOption {
> +          type = types.nullOr types.str;
> +          default = null;
> +          example = "abcd1234abcd1234abcd1234abcd1234abcd1234abcd1234abcd1234abcd1234";
> +          description = mdDoc "P2P node private key as 64 char hex string.";
> +        };

There we go:
https://github.com/NixOS/nixpkgs/blob/66fee4e79f0c1734b5f340cc9c11c89e580d87cd/nixos/modules/services/security/nwaku.nix#L35-L43
https://github.com/NixOS/nixpkgs/blob/66fee4e79f0c1734b5f340cc9c11c89e580d87cd/nixos/modules/services/security/nwaku.nix#L269
Not perfect, since if the env var name is mistyped the node will keep going and just generate a random key.
But we can fix that once the next release includes a proper flag for node key file.
