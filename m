From: "epigramengineer" <epigramengineer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam fails to launch with `You are missing the following 32-bit libraries, and Steam may not run: libc.so.6`
Date: Fri, 01 Jan 2021 20:45:08 +0000
Message-ID: <108163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108163
X-GitHub-Login: epigramengineer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Steam fails to launch with:

```
cp: cannot create regular file '/home/user/.local/share/Steam/bootstrap.tar.xz': Permission denied
Running Steam on nixos 20.09.2290.647cc06986c 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Error: You are missing the following 32-bit libraries, and Steam may not run:
libc.so.6
Can't find 'steam-runtime-check-requirements', continuing anyway
/home/user/.local/share/Steam/ubuntu12_32/steam
/home/user/.local/share/Steam/steam.sh: line 749: /home/user/.local/share/Steam/ubuntu12_32/steam: No such file or directory
```


**To Reproduce**
1. Nixos 20.09 stable channel
2. Follow the steam installation instructions at https://nixos.wiki/wiki/Steam
3. Following configuration.nix:

```
  # Video Drivers
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.prime.sync.enable = true;
  hardware.nvidia.prime.nvidiaBusId = "PCI:1:0:0";
  hardware.nvidia.prime.intelBusId = "PCI:0:2:0";
  hardware.opengl.enable = true;
  hardware.opengl.driSupport32Bit = true;
  hardware.opengl.extraPackages32 = with pkgs.pkgsi686Linux; [ libva ];

  # Sound
  hardware.pulseaudio.enable = true;
  hardware.pulseaudio.support32Bit = true;

  # System Packages
  environment.systemPackages = with pkgs; [ (steam.override { withPrimus = true; }).run ];
```

4. Run `steam` 

**Expected behavior**
Steam to launch

**Additional context**
I've successfully launched steam in the past, but recently after several channel and os upgrades I've launched again to have it fail.

**Notify maintainers**
@mkg20001 

**Metadata**
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.83, NixOS, 20.09.2290.647cc06986c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(user): `"nixpkgs-21.03pre260406.bea44d5ebe3, nixos-20.09-20.09.2290.647cc06986c"`
 - channels(root): `"nixos-unstable-21.03pre257780.e9158eca70a, nixos-20.09.2290.647cc06986c"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108163
