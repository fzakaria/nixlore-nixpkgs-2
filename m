From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openrgb: init
Date: Thu, 03 Jun 2021 05:13:58 +0000
Message-ID: <125413.rc644489365@nixpkgs.nixlore.dev>
In-Reply-To: <125413.rc644258896@nixpkgs.nixlore.dev>
References: <125413@nixpkgs.nixlore.dev> <125413.rc644258896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125413#discussion_r644489365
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

```
DevicePolicy = "closed";
DeviceAllow = [
  "char-i2c rw"
];
```

would be one hardening option that comes to mind.

https://www.freedesktop.org/software/systemd/man/systemd.resource-control.html#DeviceAllow=
