From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: support nftables with default configuration
Date: Fri, 06 Jan 2023 16:02:21 +0000
Message-ID: <209031.rc1063562735@nixpkgs.nixlore.dev>
In-Reply-To: <209031.patch.88a72182360a@nixpkgs.nixlore.dev>
References: <209031@nixpkgs.nixlore.dev> <209031.patch.88a72182360a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209031#discussion_r1063562735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -62,11 +62,10 @@ in
> [...]
> -        default = pkgs.iptables;
> -        defaultText = literalExpression "pkgs.iptables";
> +        default = config.networking.firewall.package;
> +        defaultText = literalExpression "config.networking.firewall.package";
>          type = types.package;
> -        example = literalExpression "pkgs.nftables";
> -        description = lib.mdDoc "The firewall package used by fail2ban service.";
> +        description = lib.mdDoc "The firewall package used by fail2ban service (iptables or nftables).";

```suggestion
        description = lib.mdDoc "The firewall package used by fail2ban service. Defaults to the package for your firewall (iptables or nftables).";
```
