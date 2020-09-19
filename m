From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sat, 19 Sep 2020 15:55:03 +0000
Message-ID: <89572.rc491467917@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc491344584@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc491344584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r491467917
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -84,31 +71,110 @@ in
> [...]
> +      server = {
> +        directory = mkDefault cfg.stateDir;
> +        username = cfg.user;
> +        chroot = cfg.stateDir;
> +        pidfile = ''""'';
> +        interface = mkDefault ([ "127.0.0.1" ] ++ (optional config.networking.enableIPv6 "::1"));
> +        access-control = mkDefault ([ "127.0.0.0/8 allow" ] ++ (optional config.networking.enableIPv6 "::1/128 allow"));
> +        auto-trust-anchor-file = mkIf cfg.enableRootTrustAnchor rootTrustAnchorFile;

It might indeed make sense. I don't really know how other modules are doing regarding this particular issue. I know postfix does this by default. I'd like more opinions about this before adding it.
