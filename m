From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/klipper: Add Klipper firmware options
Date: Mon, 21 Mar 2022 23:11:14 +0000
Message-ID: <165151.rc831614604@nixpkgs.nixlore.dev>
In-Reply-To: <165151.rc831588541@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev> <165151.rc831588541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151#discussion_r831614604
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/klipper-flash.nix b/pkgs/servers/klipper/klipper-flash.nix
> @@ -0,0 +1,41 @@
> [...]
> +let
> +  isNotSupported = with builtins; isNull (match ''^.*CONFIG_BOARD_DIRECTORY="(avr|stm32|lpc176x)".*$'' (readFile firmwareConfig));
> +  isNotStm = with builtins; isNull (match ''^.*CONFIG_BOARD_DIRECTORY="(stm32)".*$'' (readFile firmwareConfig));
> +in
> +writeShellApplication {
> +  name = "klipper-flash-${mcu}";
> +  runtimeInputs = [
> +    python2

Yeah it's unfortunate, but klipper is still using Python2 largely 😅
https://github.com/Klipper3d/klipper/search?p=1&q=python2

All the Makefiles, flashing python files and so on all use python2. I believe there is an ongoing attempt at klipper to rewrite everything to python3. The current "`klippy`" derivation also has python2.
