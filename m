From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/logiops: init
Date: Wed, 27 Jul 2022 17:24:24 +0000
Message-ID: <167388.rc931320244@nixpkgs.nixlore.dev>
In-Reply-To: <167388.patch.35fd7b08ab84@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev> <167388.patch.35fd7b08ab84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388#discussion_r931320244
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/logiops/default.nix b/nixos/modules/hardware/logiops/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.udev.packages = [ pkgs.logitech-udev-rules ];
> +    environment.etc."logid.cfg".source =
> +      (pkgs.formats.libconfig { }).generate "logid.cfg" cfg.settings;
> +
> +    systemd.packages = [ cfg.package ];

The upstream service definition references `/bin/kill` [here](https://github.com/PixlOne/logiops/blob/master/src/logid/logid.service.cmake#L11). Perhaps add something like the following to the packaging definition?
```nix
postFixup = ''
    substituteInPlace ${PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR}/logid.service --replace /bin/kill ${coreutils}/bin/kill
'';
```
