From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrgb: init module
Date: Thu, 30 Dec 2021 21:11:41 +0000
Message-ID: <152791.rc776867374@nixpkgs.nixlore.dev>
In-Reply-To: <152791.patch.a2bcf8564d43@nixpkgs.nixlore.dev>
References: <152791@nixpkgs.nixlore.dev> <152791.patch.a2bcf8564d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152791#discussion_r776867374
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/openrgb.nix b/nixos/modules/services/hardware/openrgb.nix
> @@ -0,0 +1,54 @@
> [...]
> +    services.udev.packages = [ cfg.package ];
> +
> +    boot.kernelModules = [ "i2c-dev" ]
> +     ++ lib.optionals (cfg.motherboard == "amd") [ "i2c-piix" ]
> +     ++ lib.optionals (cfg.motherboard == "intel") [ "i2c-i801" ];
> +
> +    systemd.services.openrgb = {
> +      description = "openrgb server daemon.";

```suggestion
      description = "OpenRGB server daemon";
```
is probably better, systemd adds the trailing `.` automatically in many places
