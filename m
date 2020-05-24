From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hidpi: Reasonable defaults for high-density displays
Date: Sun, 24 May 2020 07:16:53 +0000
Message-ID: <88669.rc429607228@nixpkgs.nixlore.dev>
In-Reply-To: <88669.rc429558487@nixpkgs.nixlore.dev>
References: <88669@nixpkgs.nixlore.dev> <88669.rc429558487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88669#discussion_r429607228
X-GitHub-Login: Mic92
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

I found an unreadable bootloader worse than a flicker-free boot. Especially since NixOS contains multiple entries a User wants to choose from.
