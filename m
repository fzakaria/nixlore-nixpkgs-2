From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 06 Mar 2023 22:34:26 +0000
Message-ID: <193679.rc1127111293@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1126884819@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1126884819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1127111293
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

I have opened an issue to support passing the key via file:

* https://github.com/waku-org/nwaku/issues/1593

But for now I know of no not disgusting way of doing this in Systemd service definition.

One disgusting way of doing this is wrapping `ExecStart` in a `bash -c` or something like that, but that's awful.
