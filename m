From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptermd: init
Date: Mon, 15 Feb 2021 18:17:09 +0000
Message-ID: <112682.rc576362265@nixpkgs.nixlore.dev>
In-Reply-To: <112682.patch.18ffb9690cec@nixpkgs.nixlore.dev>
References: <112682@nixpkgs.nixlore.dev> <112682.patch.18ffb9690cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112682#discussion_r576362265
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/uptermd.nix b/nixos/modules/services/networking/uptermd.nix
> @@ -0,0 +1,83 @@
> [...]
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        ExecStart = "${pkgs.upterm}/bin/uptermd --ssh-addr ${cfg.listenAddress}:${toString cfg.port} ${concatStringsSep " " cfg.extraFlags}";
> +
> +        # Hardening
> +        AmbientCapabilities = if cfg.port < 1024 then [ "CAP_NET_BIND_SERVICE" ] else false;

use `mkIf` here to make these optional on the boolean (`cfg.port < 1024`) and add to the description of `services.uptermd.port` that this will have an effect on the priviledges the process is being started with.

You can also drop the `[` and `]` here as the systemd module will take care of handling this properly.
