From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipu6 hardware module
Date: Sat, 08 Apr 2023 17:09:06 +0000
Message-ID: <225292.rc1161135547@nixpkgs.nixlore.dev>
In-Reply-To: <225292.rc1161123674@nixpkgs.nixlore.dev>
References: <225292@nixpkgs.nixlore.dev> <225292.rc1161123674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225292#discussion_r1161135547
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/webcam/ipu6.nix b/nixos/modules/hardware/video/webcam/ipu6.nix
> @@ -0,0 +1,44 @@
> [...]
> +    services.udev.extraRules = ''
> +      SUBSYSTEM=="intel-ipu6-psys", MODE="0660", GROUP="video"
> +    '';
> +
> +    services.v4l2-relayd = {
> +      enable = mkDefault true;
> +      input.format = mkIf (cfg.platform == "ipu6ep") (mkDefault "NV12");
> +    };

done
