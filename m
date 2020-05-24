From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hidpi: Reasonable defaults for high-density displays
Date: Sun, 24 May 2020 14:39:25 +0000
Message-ID: <88669.rc429643408@nixpkgs.nixlore.dev>
In-Reply-To: <88669.rc429558487@nixpkgs.nixlore.dev>
References: <88669@nixpkgs.nixlore.dev> <88669.rc429558487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88669#discussion_r429643408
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

`max` gives a reasonable text size at the expense of blurry font scaling and, yes, two actual panel mode changes during boot, which slows the boot process down a bit and results in a much less seamless boot transition. I feel like the kind of people who buy HiDPI laptops are generally also the kind of people likely to be unhappy about that, but the accessibility trade-off is unfortunate. (Personally I don't think the generation identifier text really adds that much since it's usually just an incrementing counter.)

My main takeaway here is that systemd-boot isn't a great option for HiDPI if you're not a fan of squinting, and the UEFI text output protocol leaves a lot to be desired in 2020... It's unfortunate that this is systemd-boot upstream's [chosen approach to HiDPI](https://github.com/systemd/systemd/issues/2750) given the amount of Linux ecosystem work towards a faster seamless boot in tandem with UEFI and modern graphics stacks.
