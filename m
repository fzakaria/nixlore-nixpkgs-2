From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: option to remove video modules from `boot.kernelModules`
Date: Fri, 14 Oct 2022 15:25:10 +0000
Message-ID: <195994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195994
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nvidia nixos module [unconditionally inserts its kernel modules into the boot process](https://github.com/NixOS/nixpkgs/blob/6594eb2fc86e22005f48aaeb1011b5a72d99e58e/nixos/modules/hardware/video/nvidia.nix#L379-L380), and there is no apparent way to disable this behaviour. Given that I've set `modesetting.enable = false`, I do not wish for any of the modules to be loaded at all until the X11 service actually starts and needs them.

I'd propose making the assignment of `kernelModules` conditional on the `modesetting` option, but not entirely sure if there would be any ramifications for doing so. I'm also unsure whether to make `nvidia-uvm` optional via a separate option (`cuda.enable`?).

### Steps to reproduce

My current attempt to fix this kind of works, but maybe I need to blacklist more modules?

```nix
{
  hardware.nvidia.modesetting.enable = false;
  boot.extraModprobeConfig = ''
    blacklist nvidia_drm
  '';
}
```

1. Boot system with nvidia gpu
2. after initrd, the second stage of boot attempts to load nvidia modules, and the console display freezes showing stage 1 initrd
  (VTs become unusable)
4. eventually X starts via `display-manager.service`, and graphics return (can't switch back to VTs though)

-----

I have a weird configuration (using a sort of GPU hotplug setup that rebinds GPUs to the nv driver as needed), but I do feel like this should be optional in some way that keeps X working normally. modesetting/drm is too much of a given these days but there are ways to avoid it for the most part... I'd appreciate some opinions if anyone has any!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195994
