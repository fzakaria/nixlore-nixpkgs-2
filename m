From: "goffrie" <goffrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Preliminary nVidia/AMD PRIME and dynamic power management support
Date: Sat, 13 Feb 2021 03:54:00 +0000
Message-ID: <100519.rc575615406@nixpkgs.nixlore.dev>
In-Reply-To: <100519.patch.44a7573032c8@nixpkgs.nixlore.dev>
References: <100519@nixpkgs.nixlore.dev> <100519.patch.44a7573032c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100519#discussion_r575615406
X-GitHub-Login: goffrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -174,6 +202,14 @@ in
> [...]
>          message = "Only one NVIDIA PRIME solution may be used at a time.";
>        }
> +      {
> +        assertion = !(syncCfg.enable && cfg.powerManagement.finegrained);
> +        message = "Sync precludes powering down the NVIDIA GPU.";
> +      }
> +      {
> +        assertion = cfg.powerManagement.enable -> offloadCfg.enable;

Should this be `cfg.powerManagement.finegrained` instead?
