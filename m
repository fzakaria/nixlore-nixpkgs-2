From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Sun, 28 Nov 2021 15:39:53 +0000
Message-ID: <102512.rc757914179@nixpkgs.nixlore.dev>
In-Reply-To: <102512.rc619572329@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.rc619572329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r757914179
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

An example of why it is good to use upstream units when possible:

https://github.com/NixOS/nixpkgs/pull/147305

> I noticed that upstream has moved from a simple service to a notify service and we never caught that because we don't use the upstream service. Let's use the upstream unit so we don't miss things like that.

Note that you can patch the `.service` file in the package to contain the proper path: https://github.com/NixOS/nixpkgs/blob/97e0158a719f34e9170a67bdebaee956eb5bc61a/pkgs/servers/caddy/default.nix#L29
