From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: use hnix-store 0.5 for hnix, update maintained packages
Date: Fri, 17 Jun 2022 07:29:32 +0000
Message-ID: <177980.rc899842495@nixpkgs.nixlore.dev>
In-Reply-To: <177980.patch.58a089bf4a6b@nixpkgs.nixlore.dev>
References: <177980@nixpkgs.nixlore.dev> <177980.patch.58a089bf4a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177980#discussion_r899842495
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -238,10 +238,16 @@ self: super: {
> [...]
>    # 2020-06-05: HACK: does not pass own build suite - `dontCheck`
> -  hnix = generateOptparseApplicativeCompletion "hnix" (dontCheck super.hnix);
> +  # 2022-06-17: Use hnix-store 0.5 until hnix 0.17
> +  hnix = generateOptparseApplicativeCompletion "hnix" (dontCheck (
> +    super.hnix.override {
> +      hnix-store-core = hnix_store_core_0_5_0_0;
> +      hnix-store-remote = hnix_store_remote_0_5_0_0.override { hnix-store-core = hnix_store_core_0_5_0_0; };
> +    }

You can likely write this a little simpler as

```suggestion
    super.hnix.overrideScope (hself: hsuper: {
      hnix-store-core = hself.hnix-store-core_0_5_0_0;
      hnix-store-remote = hself.hnix-store-remote_0_5_0_0;
    })
```
