From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipu6 hardware module
Date: Sat, 08 Apr 2023 15:12:31 +0000
Message-ID: <225292.rc1161123596@nixpkgs.nixlore.dev>
In-Reply-To: <225292.patch.e4e00d22bfb5@nixpkgs.nixlore.dev>
References: <225292@nixpkgs.nixlore.dev> <225292.patch.e4e00d22bfb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225292#discussion_r1161123596
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/webcam/ipu6.nix b/nixos/modules/hardware/video/webcam/ipu6.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    boot.extraModulePackages = [ kernelPackages.ipu6-drivers ];
> +
> +    hardware.firmware = optional (cfg.platform == "ipu6") pkgs.ipu6-camera-bin
> +      ++ optional (cfg.platform == "ipu6ep") pkgs.ipu6ep-camera-bin;

```suggestion
    hardware.firmware = with pkgs; [ ]
      ++ optional (cfg.platform == "ipu6") ipu6-camera-bin
      ++ optional (cfg.platform == "ipu6ep") ipu6ep-camera-bin;
```

Maybe like this? Aligns both lines and makes it easier to see the difference between them.
