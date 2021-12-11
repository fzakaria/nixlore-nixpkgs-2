From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.optionType` and use it for `freeformType`
Date: Sat, 11 Dec 2021 16:26:46 +0000
Message-ID: <149689.rc767170009@nixpkgs.nixlore.dev>
In-Reply-To: <149689.patch.023fa7b9239e@nixpkgs.nixlore.dev>
References: <149689@nixpkgs.nixlore.dev> <149689.patch.023fa7b9239e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149689#discussion_r767170009
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/freeform-submodules.nix b/lib/tests/modules/freeform-submodules.nix
> @@ -0,0 +1,22 @@
> [...]
> +        }))
> +      ];
> +    };
> +  };
> +
> +  config.free.xxx.foo = 10;
> +  config.free.yyy.bar = 10;
> +}

Although this is the most compelling use case, I think it'd be wise to include one which tests an option with the "type" type as well. I don't know a real use case in nixpkgs, but this came pretty close:

https://github.com/NixOS/nixpkgs/blob/b5681a7a4096b81101626a0853c28bede0495490/nixos/modules/system/activation/top-level.nix#L194
