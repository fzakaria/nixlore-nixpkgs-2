From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nat: support IPv6 NAT
Date: Mon, 30 Nov 2020 18:23:15 +0000
Message-ID: <104836.rc532806283@nixpkgs.nixlore.dev>
In-Reply-To: <104836.patch.b93a5a174663@nixpkgs.nixlore.dev>
References: <104836@nixpkgs.nixlore.dev> <104836.patch.b93a5a174663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104836#discussion_r532806283
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nat.nix b/nixos/modules/services/networking/nat.nix
> @@ -9,7 +9,16 @@ with lib;
> [...]
> -  dest = if cfg.externalIP == null then "-j MASQUERADE" else "-j SNAT --to-source ${cfg.externalIP}";
> +  mkDest = externalIP: if externalIP == null
> +                       then "-j MASQUERADE"
> +                       else "-j SNAT --to-source ${externalIP}";
> +  dest = mkDest cfg.externalIP;
> +  destIPv6 = mkDest cfg.externalIPv6;
> +
> +  enableIPv6 = config.networking.enableIPv6 && cfg.enableIPv6;

I think this might be better as an assertion, one that checks that `networking.enableIPv6` is enabled when `enableIPv6` is.
