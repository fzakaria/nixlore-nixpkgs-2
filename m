From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Wed, 16 Jun 2021 20:08:17 +0000
Message-ID: <102512.rc653008438@nixpkgs.nixlore.dev>
In-Reply-To: <102512.rc516183977@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.rc516183977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r653008438
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/decklink.nix b/nixos/modules/hardware/decklink.nix
> @@ -0,0 +1,24 @@
> [...]
> +  options.hardware.decklink.enable = mkEnableOption "Enable hardware support for the Blackmagic Design Decklink audio/video interfaces.";
> +
> +  config = mkIf cfg.enable {
> +    boot.kernelModules = [ "blackmagic" "blackmagic-io" "snd_blackmagic-io" ];
> +    boot.extraModulePackages = [ kernelPackages.decklink ];
> +
> +    # supporting service
> +    systemd.services."DecklinkVideoHelper" = {

I've finally taken that strace, see https://gist.github.com/hexchen/cc39485001ba513e0cd9c970fd695f18

I am unsure on how to act on this though, as whatever it is doing only succeeds if run as root, and I am unable to figure out why from that strace.
