From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitcoind: change to multi-instance + add tests
Date: Sat, 25 Jul 2020 11:06:27 +0000
Message-ID: <93700.rc460393998@nixpkgs.nixlore.dev>
In-Reply-To: <93700.patch.95440f040eac@nixpkgs.nixlore.dev>
References: <93700@nixpkgs.nixlore.dev> <93700.patch.95440f040eac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93700#discussion_r460393998
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -149,45 +140,118 @@ in {
> [...]
> +  };
> +
> +  config = mkIf (eachBitcoind != {}) {
> +
> +    assertions = flatten (mapAttrsToList (bitcoindName: cfg: [
> +    {
> +      assertion = (cfg.prune != null) -> (cfg.prune == "disable" || cfg.prune == "manual") || (cfg.prune == 0 || cfg.prune == 1) || (cfg.prune >= 550);
> +      message = "If set, services.bitcoind.${bitcoindName}.prune has to be "disable", "manual", 0 , 1 or >= 550.";

```suggestion
      message = "If set, services.bitcoind.${bitcoindName}.prune has to be \"disable\", \"manual\", 0 , 1 or >= 550.";
```
