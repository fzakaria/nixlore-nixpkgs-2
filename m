From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] os-specific/linux/vmm_clock: add vmm_clock
Date: Sun, 09 Jan 2022 18:11:53 +0000
Message-ID: <153923.rc780814570@nixpkgs.nixlore.dev>
In-Reply-To: <153923.patch.40e761918d7b@nixpkgs.nixlore.dev>
References: <153923@nixpkgs.nixlore.dev> <153923.patch.40e761918d7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153923#discussion_r780814570
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vmm_clock/default.nix b/pkgs/os-specific/linux/vmm_clock/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  makeFlags = [
> +    "DEPMOD=echo"
> +    "INSTALL_MOD_PATH=$(out)"
> +    "KERNELRELEASE=${kernel.modDirVersion}"
> +    "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +  ];

Without this it won't work for clang-built kernels.

```suggestion
  makeFlags = kernel.makeFlags ++ [
    "DEPMOD=echo"
    "INSTALL_MOD_PATH=$(out)"
    "KERNELRELEASE=${kernel.modDirVersion}"
    "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
  ];
```
