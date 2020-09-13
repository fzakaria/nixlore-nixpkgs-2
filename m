From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 13 Sep 2020 18:46:06 +0000
Message-ID: <89572.rc487563058@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc487559850@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc487559850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r487563058
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -89,86 +45,136 @@ in
> [...]
> +    services.unbound.settings = {
> +      server = {
> +        directory = mkDefault cfg.stateDir;
> +        username = cfg.user;
> +        chroot = cfg.stateDir;
> +        pidfile = ''""'';
> +        interface = mkDefault ([ "127.0.0.1" ] ++ (optional config.networking.enableIPv6 "::1"));
> +        access-control = mkDefault [ "127.0.0.0/24 allow" ];

might also want to add `::1/128` while we're at it. interface also has an optional IPv6 address, so why doesn't access-control?
