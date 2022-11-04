From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightdm-mobile-greeter: init at 2022-10-30
Date: Fri, 04 Nov 2022 08:55:47 +0000
Message-ID: <199154.rc1013762711@nixpkgs.nixlore.dev>
In-Reply-To: <199154.patch.ed9998cf2a5e@nixpkgs.nixlore.dev>
References: <199154@nixpkgs.nixlore.dev> <199154.patch.ed9998cf2a5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199154#discussion_r1013762711
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/mobile.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/mobile.nix
> @@ -0,0 +1,30 @@
> [...]
> +    services.xserver.displayManager.lightdm.greeters.mobile = {
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc ''
> +          Whether to enable lightdm-mobile-greeter as the lightdm greeter.
> +        '';
> +      };

Not sure if we want to simplify it as 

```nix
enable = mkEnableOption (lib.mdDoc "lightdm-mobile-greeter as the lightdm greeter");
```
