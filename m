From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Preliminary nVidia/AMD PRIME and dynamic power management support
Date: Tue, 28 Sep 2021 04:30:45 +0000
Message-ID: <100519.rc717214491@nixpkgs.nixlore.dev>
In-Reply-To: <100519.rc575615406@nixpkgs.nixlore.dev>
References: <100519@nixpkgs.nixlore.dev> <100519.rc575615406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100519#discussion_r717214491
X-GitHub-Login: veprbl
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

#139630
