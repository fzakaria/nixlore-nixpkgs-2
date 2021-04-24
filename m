From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Sat, 24 Apr 2021 03:13:27 +0000
Message-ID: <102512.rc619572329@nixpkgs.nixlore.dev>
In-Reply-To: <102512.patch.96b1cabc810e@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.patch.96b1cabc810e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r619572329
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

```suggestion
    systemd.services.DecklinkVideoHelper = {
```

Quotes do nothing here.
