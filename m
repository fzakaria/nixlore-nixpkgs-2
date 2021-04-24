From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Sat, 24 Apr 2021 03:15:04 +0000
Message-ID: <102512.rc619572473@nixpkgs.nixlore.dev>
In-Reply-To: <102512.rc619572329@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.rc619572329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r619572473
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/decklink.nix b/nixos/modules/hardware/decklink.nix
> @@ -0,0 +1,21 @@
> [...]
> +in
> +{
> +  options.hardware.decklink.enable = mkEnableOption "Enable hardware support for the Blackmagic Design Decklink audio/video interfaces.";
> +
> +  config = mkIf cfg.enable {
> +    boot.kernelModules = [ "blackmagic" "blackmagic-io" "snd_blackmagic-io" ];
> +    boot.extraModulePackages = [ kernelPackages.decklink ];
> +    systemd.services."DecklinkVideoHelper" = {

Given this `systemd` unit is an exact copy of the unit provided by the vendor can we just use it instead? As @petabyteboy mentioned we might be able to apply some hardening options, but on top of the include `systemd` unit.

`systemd.packages = [ pkgs.blackmagicDesktopVideo ];` assuming the `.service` file is included in the package.
