From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geth: initial service
Date: Sun, 21 Feb 2021 21:58:16 +0000
Message-ID: <106983.rc579872148@nixpkgs.nixlore.dev>
In-Reply-To: <106983.rc579868763@nixpkgs.nixlore.dev>
References: <106983@nixpkgs.nixlore.dev> <106983.rc579868763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106983#discussion_r579872148
X-GitHub-Login: bachp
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

@adisbladis My proposal would be to change it to either: 
1. `types.nullOr types.str`
2. `types.nullOr types.enum [ "goerli" "rinkeby" "yolov2" "ropsten" ]`

Do you have a preference?

1. is more flexible as it allows any protential network without extending the service. 2. Is safer but requires to update the service in lockstep with the package.
