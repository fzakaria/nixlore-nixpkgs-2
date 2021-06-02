From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openrgb: init
Date: Wed, 02 Jun 2021 19:42:37 +0000
Message-ID: <125413.rc644269567@nixpkgs.nixlore.dev>
In-Reply-To: <125413.rc644258896@nixpkgs.nixlore.dev>
References: <125413@nixpkgs.nixlore.dev> <125413.rc644258896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125413#discussion_r644269567
X-GitHub-Login: jonringer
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

oh, I could only get this to work as root, but I guess I also haven't read the documentation since i first added the package ~year ago
