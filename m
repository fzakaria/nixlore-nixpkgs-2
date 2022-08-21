From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] opengl: use requiredKernelConfig
Date: Sun, 21 Aug 2022 01:16:31 +0000
Message-ID: <187588.rc950767852@nixpkgs.nixlore.dev>
In-Reply-To: <187588.patch.33a470b745f1@nixpkgs.nixlore.dev>
References: <187588@nixpkgs.nixlore.dev> <187588.patch.33a470b745f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187588#discussion_r950767852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
> @@ -125,14 +125,9 @@ in
> [...]
> -      }
> -      { assertion = cfg.driSupport32Bit -> (config.boot.kernelPackages.kernel.features.ia32Emulation or false);
> -        message = "Option driSupport32Bit requires a kernel that supports 32bit emulation";
> -      }
> -    ];
> +    system.requiredKernelConfig =
> +      lib.optional cfg.driSupport32Bit
> +      (config.lib.kernelConfig.isYes "IA32_EMULATION");

```suggestion
    system.requiredKernelConfig = lib.optional cfg.driSupport32Bit (config.lib.kernelConfig.isYes "IA32_EMULATION");
```
