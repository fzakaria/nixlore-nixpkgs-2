From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Sat, 14 May 2022 11:31:16 +0000
Message-ID: <172660.c1126695784@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#issuecomment-1126695784
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 6 packages failed to build:

Confirmed, they have been broken before:
```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:NixOS/nixpkgs/master#linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta
error: builder for '/nix/store/lxkcdmrpxl2hi2isj7d44wd4nzgyqbcp-nvidia-x11-470.62.13-5.17.7.drv' failed with exit code 2;
       last 10 log lines:
       > /build/NVIDIA-Linux-x86_64-470.62.13/kernel/common/inc/os-interface.h:27:10: fatal error: stdarg.h: No such file or directory
       >    27 | #include <stdarg.h>

$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:NixOS/nixpkgs/master#linuxPackages.nvidiaPackages.vulkan_beta
(success)
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#linuxPackages.nvidiaPackages.vulkan_beta
(success)
```
@NickCao do you think we could mark these exact 6 variants as `broken = true`?
