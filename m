From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Sun, 28 Nov 2021 15:54:50 +0000
Message-ID: <102512.rc757916016@nixpkgs.nixlore.dev>
In-Reply-To: <102512.patch.96b1cabc810e@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.patch.96b1cabc810e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r757916016
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/decklink.nix b/nixos/modules/hardware/decklink.nix
> @@ -0,0 +1,17 @@
> [...]
> +in
> +{
> +  options.hardware.decklink.enable = mkEnableOption "hardware support for the Blackmagic Design Decklink audio/video interfaces";
> +
> +  config = mkIf cfg.enable {
> +    boot.kernelModules = [ "blackmagic" "blackmagic-io" "snd_blackmagic-io" ];
> +    boot.extraModulePackages = [ kernelPackages.decklink ];
> +    systemd.packages = [ pkgs.blackmagicDesktopVideo ];

```suggestion
    systemd.packages = [ pkgs.blackmagicDesktopVideo ];
    systemd.services.DecklinkVideoHelper.wantedBy = [ "multi-user.target" ];
```

See https://github.com/NixOS/nixpkgs/issues/81138 for details.
