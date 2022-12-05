From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Mon, 05 Dec 2022 20:57:55 +0000
Message-ID: <193216.rc1040087961@nixpkgs.nixlore.dev>
In-Reply-To: <193216.r1205258323@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.r1205258323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1040087961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/nimbus/beacon-node.nix b/nixos/modules/services/blockchain/nimbus/beacon-node.nix
> @@ -0,0 +1,236 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    assertions = [
> +      { assertion = length cfg.web3Urls > 0;
> +        message = "Nimbus beacon node requires at least one Web3 URL to work!"; }

This should mention the settings path.
