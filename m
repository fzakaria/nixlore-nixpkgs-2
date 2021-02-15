From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptermd: init
Date: Mon, 15 Feb 2021 18:29:30 +0000
Message-ID: <112682.rc576367194@nixpkgs.nixlore.dev>
In-Reply-To: <112682.rc576362308@nixpkgs.nixlore.dev>
References: <112682@nixpkgs.nixlore.dev> <112682.rc576362308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112682#discussion_r576367194
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/uptermd.nix b/nixos/modules/services/networking/uptermd.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        ExecStart = "${pkgs.upterm}/bin/uptermd --ssh-addr ${cfg.listenAddress}:${toString cfg.port} ${concatStringsSep " " cfg.extraFlags}";
> +
> +        # Hardening
> +        AmbientCapabilities = if cfg.port < 1024 then [ "CAP_NET_BIND_SERVICE" ] else false;
> +        CapabilityBoundingSet = if cfg.port < 1024 then [ "CAP_NET_BIND_SERVICE" ] else false;

Also you can probably just drop this line. The process has to support requesting these capabilities.
