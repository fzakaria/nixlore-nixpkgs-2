From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDM: can't launch a wayland session while using NVIDIA's proprietary driver
Date: Mon, 03 Jan 2022 16:42:04 +0000
Message-ID: <153355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153355
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Despite #147153, GDM doesn't allow me to use a GNOME Wayland session while using NVIDIA's proprietary driver. The little menu at the bottom-right isn't there.
To mark my point, while using Nouveau, there is no problem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable NVIDIA's proprietary driver :
```nix
{
  hardware.nvidia.modesetting.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
}
```
2. Reboot
3. Notice that the menu to choose a different session isn't present
4. Replace NVIDIA's proprietary driver by Nouveau :
```nix
{
  services.xserver.videoDrivers = [ "nouveau" ];
}
```
5. Reboot
6. We can now choose the GNOME Wayland session.

### Expected behavior
GDM should allow me to launch a Wayland session while using NVIDIA's proprietary driver.

### Notify maintainers
@hedning @jtojnar @dasj19 @maxeaubrey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.11-xanmod1-tt, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - nixpkgs: `/nix/store/bwvj37279glrmh4bipw0lw0dqgsl7gfi-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153355
