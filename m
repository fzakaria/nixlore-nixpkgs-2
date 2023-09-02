From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.argon2-cffi: 21.3.0 -> 23.1.0, cleanup
Date: Sat, 02 Sep 2023 02:37:48 +0000
Message-ID: <252834.rc1313697748@nixpkgs.nixlore.dev>
In-Reply-To: <252834.patch.adf495d55f13@nixpkgs.nixlore.dev>
References: <252834@nixpkgs.nixlore.dev> <252834.patch.adf495d55f13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252834#discussion_r1313697748
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argon2-cffi/default.nix b/pkgs/development/python-modules/argon2-cffi/default.nix
> @@ -1,42 +1,36 @@
> [...]
> -    cffi
> -  ];
> +  propagatedBuildInputs = [ argon2-cffi-bindings ];
>  
> -  ARGON2_CFFI_USE_SSE2 = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) "0";
> -
> -  nativeCheckInputs = [ hypothesis pytest wheel ];
> +  nativeCheckInputs = [ hypothesis pytest ];

```suggestion
  nativeCheckInputs = [ hypothesis pytestCheckHook ];
```
Would you please change pytest to pytestCheckHook?
