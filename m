From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Fri, 21 Jul 2023 07:17:10 +0000
Message-ID: <240982.rc1270309434@nixpkgs.nixlore.dev>
In-Reply-To: <240982.rc1268763082@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.rc1268763082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1270309434
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
> @@ -0,0 +1,281 @@
> [...]
> +      (lib.mapAttrsToList makeNat64Unit cfg.nat64 ++
> +       lib.mapAttrsToList makeSiitUnit cfg.siit);
> +
> +    # Check the configuration of each instance
> +    system.checks = lib.optional (cfg.nat64 != {} || cfg.siit != {})
> +      (pkgs.runCommand "jool-validated"
> +        {
> +          nativeBuildInputs = with pkgs.buildPackages; [ jool-cli ];

Ok, I used `buildPackages.jool-cli`.
