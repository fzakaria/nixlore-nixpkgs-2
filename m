From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Sun, 28 Nov 2021 14:27:00 +0000
Message-ID: <102512.rc757904643@nixpkgs.nixlore.dev>
In-Reply-To: <102512.rc619572329@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.rc619572329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r757904643
X-GitHub-Login: davidak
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

That sounds good to me. We can add a warning and link to an issue to fix it later.
Maybe upstream could even change their systemd unit to use less permissions.
