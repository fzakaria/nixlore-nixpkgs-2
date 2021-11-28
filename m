From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Sun, 28 Nov 2021 15:31:20 +0000
Message-ID: <102512.rc757913065@nixpkgs.nixlore.dev>
In-Reply-To: <102512.rc619572329@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.rc619572329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r757913065
X-GitHub-Login: hexchen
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

I don't exactly understand why we would want to ship the original systemd service to be quite honest, since doing that would require doing a text replacement of the hardcoded path in the service file, where templating it with nix seems more sensible.
