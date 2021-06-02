From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openrgb: init
Date: Wed, 02 Jun 2021 19:54:29 +0000
Message-ID: <125413.rc644276643@nixpkgs.nixlore.dev>
In-Reply-To: <125413.rc644258896@nixpkgs.nixlore.dev>
References: <125413@nixpkgs.nixlore.dev> <125413.rc644258896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125413#discussion_r644276643
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/openrgb.nix b/nixos/modules/hardware/openrgb.nix
> @@ -0,0 +1,59 @@
> [...]
> +    # should be ran as root, to have write access to hardware
> +    systemd.services.openrgb = {
> +      description = "OpenRGB server";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/openrgb --server --server-port ${toString cfg.server.port}";
> +        Restart = "always";

Really depends on what resources it tries to use, but this crosses over into elaborate hardening options in systemd and maybe some udev options.
