From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/klipper: Add Klipper firmware options
Date: Mon, 21 Mar 2022 22:20:15 +0000
Message-ID: <165151.rc831589263@nixpkgs.nixlore.dev>
In-Reply-To: <165151.patch.2da038a900f3@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev> <165151.patch.2da038a900f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151#discussion_r831589263
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/klipper-flash.nix b/pkgs/servers/klipper/klipper-flash.nix
> @@ -0,0 +1,41 @@
> [...]
> +, stm32flash
> +, mcu ? "mcu"
> +, flashDevice ? "/dev/null"
> +, firmwareConfig ? ./simulator.cfg
> +}:
> +let
> +  isNotSupported = with builtins; isNull (match ''^.*CONFIG_BOARD_DIRECTORY="(avr|stm32|lpc176x)".*$'' (readFile firmwareConfig));
> +  isNotStm = with builtins; isNull (match ''^.*CONFIG_BOARD_DIRECTORY="(stm32)".*$'' (readFile firmwareConfig));

I think this is better done with a single var: `boardArch`. You can then just check whether `boardArch` is in `supportedArches`.

You then can also make `runtimeInputs` conditional on the `boardArch`.
