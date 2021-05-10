From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak bson and mongoDB
Date: Mon, 10 May 2021 10:09:14 +0000
Message-ID: <122428.rc629235230@nixpkgs.nixlore.dev>
In-Reply-To: <122428.patch.c37e1af875c9@nixpkgs.nixlore.dev>
References: <122428@nixpkgs.nixlore.dev> <122428.patch.c37e1af875c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122428#discussion_r629235230
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1898,4 +1898,19 @@ EOT
>      })
>    ];
>  
> +  bson = overrideCabal super.bson (drv: {
> +    # We replace 'network' by 'network-bsd' because cabal2nix cannot correctly that pick up.

```suggestion
    # We replace 'network' by 'network-bsd' because cabal2nix cannot correctly pick that up.
```
