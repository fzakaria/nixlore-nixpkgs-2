From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/klipper: Add Klipper firmware options
Date: Tue, 22 Mar 2022 09:53:16 +0000
Message-ID: <165151.rc831978145@nixpkgs.nixlore.dev>
In-Reply-To: <165151.rc831559882@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev> <165151.rc831559882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151#discussion_r831978145
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/klipper-firmware.nix b/pkgs/servers/klipper/klipper-firmware.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "KCONFIG_CONFIG=${firmwareConfig}"
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp ./.config $out/config
> +    cp -r out/* $out
> +  '' + lib.optionalString (flashDevice != null) "make FLASH_DEVICE=${toString flashDevice} OUT=$out/ KCONFIG_CONFIG=$out/config flash";

Nix builds should never cause side-effects: They only take build inputs and put files in designated output paths in `/nix/store`. Only the user can cause side-effects, such as by running the activation script in a NixOS system profile thereby making the config actually take effect. Until the configuration is activated, it's entirely "static" and doesn't affect the operation of the running system. What you have here doesn't work in a normal sandboxed setup, and builds don't always happen on the host connected to the printer (e.g., with deployment tools like NixOps and Colmena).

If it's difficult to separate the flash routine for those tricky arches, then we shouldn't do it at all at the moment. Let's get `klipper-flash` in first, and maybe send patches upstream to make things better. A big warning doesn't make it acceptable - It's inconsistent with how Nix works.

> Should I create an additional oneshot systemd unit for flashing? That would just start and then would have the same effect as "uncontrollably" flashing on Nix build.

Services don't get started unless you add `wantedBy = [ "multi-user.target" ];` or otherwise insert dependencies from other units.
