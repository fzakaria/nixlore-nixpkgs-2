From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/klipper: Add Klipper firmware options
Date: Mon, 21 Mar 2022 22:11:55 +0000
Message-ID: <165151.rc831584860@nixpkgs.nixlore.dev>
In-Reply-To: <165151.patch.b391d98a7103@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev> <165151.patch.b391d98a7103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151#discussion_r831584860
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -69,6 +67,26 @@ in
> [...]
> +          (submodule {
> +            options = {
> +              enableFlashing = mkEnableOption ''
> +                automatic flashing of firmware to microcontroller
> +
> +                WARNING: Be careful with this option. Enabling this will automatically flash your microcontroller on e.g. nixos-rebuild.
> +                This can potentially brick your microcontroller. Alternatively, use `klipper-flash-$mcu` to flash manually.
> +              '';

```suggestion
              flashing.enable = mkEnableOption ''
                automatic flashing of firmware to microcontroller

                WARNING: Be careful with this option. Enabling this will automatically flash your microcontroller on e.g. nixos-rebuild.
                This can potentially brick your microcontroller. Alternatively, use `klipper-flash-$mcu` to flash manually.
              '';
```
