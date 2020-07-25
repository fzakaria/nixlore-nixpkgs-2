From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitcoind: change to multi-instance + add tests
Date: Sat, 25 Jul 2020 15:47:16 +0000
Message-ID: <93700.rc460416999@nixpkgs.nixlore.dev>
In-Reply-To: <93700.rc460394045@nixpkgs.nixlore.dev>
References: <93700@nixpkgs.nixlore.dev> <93700.rc460394045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93700#discussion_r460416999
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -149,45 +140,118 @@ in {
> [...]
> -    users.users.${cfg.user} = {
> +  };
> +
> +  config = mkIf (eachBitcoind != {}) {
> +
> +    assertions = flatten (mapAttrsToList (bitcoindName: cfg: [
> +    {
> +      assertion = (cfg.prune != null) -> (cfg.prune == "disable" || cfg.prune == "manual") || (cfg.prune == 0 || cfg.prune == 1) || (cfg.prune >= 550);

Nice.
