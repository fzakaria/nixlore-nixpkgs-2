From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] opengl: use requiredKernelConfig
Date: Sat, 20 Aug 2022 16:49:21 +0000
Message-ID: <187588.rc950716060@nixpkgs.nixlore.dev>
In-Reply-To: <187588.patch.33a470b745f1@nixpkgs.nixlore.dev>
References: <187588@nixpkgs.nixlore.dev> <187588.patch.33a470b745f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187588#discussion_r950716060
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
> @@ -125,14 +125,10 @@ in
> [...]
> -      { assertion = cfg.driSupport32Bit -> (config.boot.kernelPackages.kernel.features.ia32Emulation or false);
> -        message = "Option driSupport32Bit requires a kernel that supports 32bit emulation";
> -      }
> -    ];
> +    system.requiredKernelConfig =
> +      if cfg.driSupport32Bit
> +      then map config.lib.kernelConfig.isYes [ "IA32_EMULATION" ]
> +      else null;

Did you test this? The option accepts a list, `null` shouldn't work.
Anyway, I suggest

```suggestion
    system.requiredKernelConfig =
      lib.optional cfg.driSupport32Bit 
      (config.lib.kernelConfig.isYes "IA32_EMULATION")
```
