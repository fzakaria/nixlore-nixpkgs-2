From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hidpi: Reasonable defaults for high-density displays
Date: Sat, 23 May 2020 16:10:34 +0000
Message-ID: <88669.rc429558487@nixpkgs.nixlore.dev>
In-Reply-To: <88669.r417288035@nixpkgs.nixlore.dev>
References: <88669@nixpkgs.nixlore.dev> <88669.r417288035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88669#discussion_r429558487
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/high-dpi.nix b/nixos/modules/hardware/video/high-dpi.nix
> @@ -0,0 +1,16 @@
> [...]
> +  options.hardware.video.high-dpi.enable = mkEnableOption "Font/DPI configuration optimized for High-DPI displays";
> +
> +  config = mkIf config.hardware.video.high-dpi.enable {
> +    console.font = lib.mkDefault "latarcyrheb-sun32";
> +
> +    # Needed when typing in passwords for full disk encryption
> +    console.earlySetup = mkDefault true;
> +    boot.loader.systemd-boot.consoleMode = mkDefault "1";

I tried this on a Huawei MateBook X Pro 2018. Unfortunately it resulted in a small bootloader interface centred in the middle of the screen rather than stretching to fill the entire thing, but the default isn't great either; hopefully this will help on some hardware.

I have a minor worry that if changing this from the default of `"keep"` ends up changing the actual display resolution, it'll counteract the general ecosystem efforts towards keeping the native display mode throughout the boot process to achieve a flicker-free boot (see e.g. [Fedora Project Wiki](https://fedoraproject.org/wiki/Changes/FlickerFreeBoot), [Gentoo Wiki](https://wiki.gentoo.org/wiki/Flicker_Free_Boot)). Hopefully since this is an emulated text mode, it'll just be drawn on top of the native panel resolution, but it'd be good to know if there's any visible flicker/mode change delay on firmware that actually supports this mode properly.
