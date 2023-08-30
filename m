From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.web3: fix darwin builds
Date: Wed, 30 Aug 2023 13:22:37 +0000
Message-ID: <251383.rc1310275093@nixpkgs.nixlore.dev>
In-Reply-To: <251383.patch.aa3582365788@nixpkgs.nixlore.dev>
References: <251383@nixpkgs.nixlore.dev> <251383.patch.aa3582365788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251383#discussion_r1310275093
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
> @@ -33,24 +33,30 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  # Note: to reflect the extra_requires in main/setup.py.
> +  passthru.optional-dependencies = {
> +    # tester = [ eth-tester py-geth ];
> +    # linter = [ ... ];
> +    # docs = [ ... ];
> +    # dev = [ ... ];

```suggestion
```
These dependencies are for development, so we don't need them.
