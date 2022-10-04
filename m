From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Tue, 04 Oct 2022 11:58:28 +0000
Message-ID: <193216.rc986776453@nixpkgs.nixlore.dev>
In-Reply-To: <193216.r1129790163@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.r1129790163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r986776453
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/nimbus/beacon-node.nix b/nixos/modules/services/blockchain/nimbus/beacon-node.nix
> @@ -0,0 +1,236 @@
> [...]
> +          group = mkOption {
> +            type = types.str;
> +            default = "nimbus";
> +            description = mdDoc "Group name for Nimbus beacon node service.";
> +          };
> +        };
> +
> +        dataDir = mkOption {

How is this directory being created? Consider [this](https://github.com/NixOS/nixpkgs/commit/5e32ec39cac10c8bf48de741a3d07cdee74e259f) pattern where `StateDirectory` is used to provision the `dataDir`, but only if it is `/var/lib/nimbus-beacon-node`.
