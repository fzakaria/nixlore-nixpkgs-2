From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: tailscale: option to disable path warning
Date: Thu, 13 Oct 2022 22:05:33 +0000
Message-ID: <194768.rc995162141@nixpkgs.nixlore.dev>
In-Reply-To: <194768.rc994181614@nixpkgs.nixlore.dev>
References: <194768@nixpkgs.nixlore.dev> <194768.rc994181614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194768#discussion_r995162141
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -41,15 +48,15 @@ in {
>    };
>  
>    config = mkIf cfg.enable {
> -    warnings = optional (firewallOn && rpfIsStrict) "Strict reverse path filtering breaks Tailscale exit node use and some subnet routing setups. Consider setting `networking.firewall.checkReversePath` = 'loose'";
> +    warnings = optional (firewallOn && rpfIsStrict && !cfg.ignoreReversePathFilter) "Strict reverse path filtering breaks Tailscale exit node use and some subnet routing setups. Consider setting `networking.firewall.checkReversePath` = 'loose'";

great suggestion! thanks and done
