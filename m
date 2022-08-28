From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Sun, 28 Aug 2022 16:51:39 +0000
Message-ID: <188273.rc956755055@nixpkgs.nixlore.dev>
In-Reply-To: <188273.rc956749263@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev> <188273.rc956749263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#discussion_r956755055
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -156,7 +222,7 @@ in
>            (mcu: firmware: pkgs.klipper-flash.override {
>              mcu = lib.strings.sanitizeDerivationName mcu;
>              klipper-firmware = firmware;
> -            flashDevice = cfg.settings."${mcu}".serial;
> +            flashDevice = default cfg.firmwares."${mcu}".serial cfg.settings."${mcu}".serial;

Because otherwise there wouldn't be a way to specify serial port if you use `configFile` instead of `settings `
