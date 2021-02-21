From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geth: initial service
Date: Sun, 21 Feb 2021 22:32:47 +0000
Message-ID: <106983.rc579876567@nixpkgs.nixlore.dev>
In-Reply-To: <106983.rc579868763@nixpkgs.nixlore.dev>
References: <106983@nixpkgs.nixlore.dev> <106983.rc579868763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106983#discussion_r579876567
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix
> @@ -0,0 +1,198 @@
> [...]
> +        MemoryDenyWriteExecute = "true";
> +      };
> +
> +      script = ''
> +        ${cfg.package}/bin/geth \
> +          --nousb \
> +          --ipcdisable \
> +          ${optionalString (cfg.network == "goerli") "--goerli"} \

I think I prefer option 2. If you want to use a network which is not defined in the module you can always use `extraOptions`.
