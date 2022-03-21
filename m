From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/klipper: Add Klipper firmware options
Date: Mon, 21 Mar 2022 23:19:12 +0000
Message-ID: <165151.rc831617776@nixpkgs.nixlore.dev>
In-Reply-To: <165151.rc831585523@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev> <165151.rc831585523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151#discussion_r831617776
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -69,6 +67,26 @@ in
> [...]
> +                automatic flashing of firmware to microcontroller
> +
> +                WARNING: Be careful with this option. Enabling this will automatically flash your microcontroller on e.g. nixos-rebuild.
> +                This can potentially brick your microcontroller. Alternatively, use `klipper-flash-$mcu` to flash manually.
> +              '';
> +              firmwareConfig = mkOption {
> +                type = path;
> +                description = "Path to firmware config which is generated using `klipper-genconf`";

I think there is a misunderstanding in what `klipper-genconf` is intended to do:

The current flow to get the `configFile` for the firmware is as following:
1. Understand how klipper builds the firmware
2. Clone klipper repo
3. `nix-shell -p python2`
4. `make menuconfig`
5. Look for the `.config` file

`klipper-genconf` compresses all of them for convenience. It is intended as a standalone helper script which is used once to retrieve the firmware configuration that klipper understands. Internally it uses menuconfig, something which is interactive. So with this tool, hopefully nobody has to understand how the build process with all the Makefiles at klipper works and can just generate and use it.
