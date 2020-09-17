From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Thu, 17 Sep 2020 09:57:12 +0000
Message-ID: <89572.rc490120842@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc487558637@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc487558637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r490120842
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -89,86 +45,136 @@ in
> [...]
> +      server = {
> +        directory = mkDefault cfg.stateDir;
> +        username = cfg.user;
> +        chroot = cfg.stateDir;
> +        pidfile = ''""'';
> +        interface = mkDefault ([ "127.0.0.1" ] ++ (optional config.networking.enableIPv6 "::1"));
> +        access-control = mkDefault [ "127.0.0.0/24 allow" ];
> +        auto-trust-anchor-file = mkDefault (if cfg.enableRootTrustAnchor then rootTrustAnchorFile else null);

Works as expected now, thanks!
