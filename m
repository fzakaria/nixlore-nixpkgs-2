From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geth: initial service
Date: Sun, 21 Feb 2021 21:28:12 +0000
Message-ID: <106983.rc579868490@nixpkgs.nixlore.dev>
In-Reply-To: <106983.patch.3ec9637a059d@nixpkgs.nixlore.dev>
References: <106983@nixpkgs.nixlore.dev> <106983.patch.3ec9637a059d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106983#discussion_r579868490
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix
> @@ -0,0 +1,198 @@
> [...]
> +        default = "full";
> +        description = ''
> +           Blockchain garbage collection mode.
> +        '';
> +      };
> +
> +      extraArgs = mkOption {
> +        type = types.str;

```suggestion
        type = types.listOf types.str;
        description = "Additional arguments passed to Go Ethereum."
        default = [ ];
```
