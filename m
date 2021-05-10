From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak bson and mongoDB
Date: Mon, 10 May 2021 10:40:28 +0000
Message-ID: <122428.rc629253748@nixpkgs.nixlore.dev>
In-Reply-To: <122428.patch.c37e1af875c9@nixpkgs.nixlore.dev>
References: <122428@nixpkgs.nixlore.dev> <122428.patch.c37e1af875c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122428#discussion_r629253748
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1898,4 +1898,19 @@ EOT
> [...]
> +      cryptohash-md5
> +      data-binary-ieee754
> +      mtl
> +      network-bsd # network-bsd AND NOT network
> +      text
> +      time
> +    ];
> +  });

This should be much simpler and not require us to maintain a list of dependencies

```suggestion
  bson =  appendConfigureFlag (super.bson.override { network = self.network-bsd; }) "-f-_old_network";
```
