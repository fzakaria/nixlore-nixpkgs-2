From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: tailscale: option to disable path warning
Date: Thu, 13 Oct 2022 06:02:48 +0000
Message-ID: <194768.rc994181614@nixpkgs.nixlore.dev>
In-Reply-To: <194768.patch.00111980f1d9@nixpkgs.nixlore.dev>
References: <194768@nixpkgs.nixlore.dev> <194768.patch.00111980f1d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194768#discussion_r994181614
X-GitHub-Login: LunNova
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

Might be worth mentioning the option to silence it here?
```suggestion
    warnings = optional (firewallOn && rpfIsStrict && !cfg.ignoreReversePathFilter) "Strict reverse path filtering breaks Tailscale exit node use and some subnet routing setups. Consider setting `networking.firewall.checkReversePath` = 'loose', or silence this warning with `services.tailscale.ignoreReversePathFilter = true;`";
```
