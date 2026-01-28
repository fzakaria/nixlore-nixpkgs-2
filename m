From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Wed, 28 Jan 2026 18:50:54 +0000
Message-ID: <225601.rc2738046086@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc2729613816@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc2729613816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r2738046086
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -7,783 +7,452 @@
> [...]
> +                        }
> +                      ]
> +                  ) attrset
> +                )
> +              );
> +            in
> +            listToAttrs (unwrap "" attrset);
> +          mkKeyValue = generators.mkKeyValueDefault { mkValueString = print; } " = ";

The difference is spaces.

Don't you think "enabled = true" is prettier than "enabled=true"? :grin: 

Also, default ini doesn't know how to encode lists... but mainly spaces!
