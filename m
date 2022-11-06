From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: init module
Date: Sun, 06 Nov 2022 20:05:24 +0000
Message-ID: <199855.rc1014884969@nixpkgs.nixlore.dev>
In-Reply-To: <199855.patch.0908fac2ce69@nixpkgs.nixlore.dev>
References: <199855@nixpkgs.nixlore.dev> <199855.patch.0908fac2ce69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199855#discussion_r1014884969
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/ethereum/lighthouse.nix b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
> @@ -0,0 +1,294 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf (cfg.beacon.enable || cfg.validator.enable) {
> +
> +    environment.systemPackages = [ pkgs.lighthouse ] ;
> +
> +    networking.firewall = mkIf cfg.beacon.enable {

We should not automatically open ports in a service. See https://github.com/NixOS/nixpkgs/issues/19504#issuecomment-253458728
