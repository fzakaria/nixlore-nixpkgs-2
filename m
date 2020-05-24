From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hidpi: Reasonable defaults for high-density displays
Date: Sun, 24 May 2020 14:40:38 +0000
Message-ID: <88669.rc429643544@nixpkgs.nixlore.dev>
In-Reply-To: <88669.rc429559891@nixpkgs.nixlore.dev>
References: <88669@nixpkgs.nixlore.dev> <88669.rc429559891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88669#discussion_r429643544
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/high-dpi.nix b/nixos/modules/hardware/video/high-dpi.nix
> @@ -0,0 +1,16 @@
> +{ lib, pkgs, config, ...}:
> +with lib;
> +
> +{
> +  options.hardware.video.high-dpi.enable = mkEnableOption "Font/DPI configuration optimized for High-DPI displays";
> +
> +  config = mkIf config.hardware.video.high-dpi.enable {
> +    console.font = lib.mkDefault "latarcyrheb-sun32";

For Terminus, `ter-132n.psf.gz` would be a reasonable choice. The current `ter-u28n.psf.gz` is smaller (14x28 vs. 16x32) than `latarcyrheb-sun32` and focuses on Ukrainian language support (the `u` in the legend).
