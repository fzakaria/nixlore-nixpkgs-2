From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Plasma Activities reset on reboot
Date: Mon, 21 Aug 2023 20:58:16 +0000
Message-ID: <250619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250619
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After every reboot reboot, my KDE Plasma Activities (not Virtual Desktops) are unavailable in the Activity Switcher on my panel.  I can get them back by going to System Settings→Workspace Behaviour→Activities and renaming each activity (and renaming back), but all activities other than the one my session booted into have been reset to defaults, as if they were just created.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create more than one activity
2. Change wallpaper on and add a widget to all activities
3. Reboot
4. Log in

### Expected behavior
For all activities to persist across reboots.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
This probably isn't relevant, but just in case, my rootfs is a tmpfs, with all directories in `/` mounted from ZFS datasets.

filesystems in NixOS configuration
```nix
_: {
  # /tmp is backed by disk instead of being a tmpfs, in order to save RAM.
  # Wipe it on boot.
  boot.tmp.cleanOnBoot = true;
  fileSystems =
    {
      "/" = {
        device = "none";
        fsType = "tmpfs";
        options = ["mode=755"];
      };

      "/boot" = {
        device = "/dev/disk/by-uuid/F4D3-E3D5";
        fsType = "vfat";
        options = ["X-mount.mkdir" "x-gvfs-hide"];
      };

      "/boot2" = {
        device = "/dev/disk/by-uuid/F4DB-E940";
        fsType = "vfat";
        options = ["X-mount.mkdir" "x-gvfs-hide"];
      };
    }
    // builtins.mapAttrs (mountpoint: dataset: {
      device = dataset;
      fsType = "zfs";
      options = ["zfsutil" "x-gvfs-hide"];
    })
    {
      # NixOS
      "/tmp" = "rpool/nixos/tmp";
      "/nix" = "rpool/nixos/nix";
      "/etc" = "rpool/nixos/etc";
      "/var" = "rpool/nixos/var";
      "/var/lib" = "rpool/nixos/var/lib";
      "/var/log" = "rpool/nixos/var/log";
      "/var/spool" = "rpool/nixos/var/spool";
      # User data
      "/home" = "rpool/userdata/home";
      "/root" = "rpool/userdata/home/root";
      "/home/aidan" = "rpool/userdata/home/aidan";
    };
}
```
### Notify maintainers
Unsure of maintainers, so tagging some recent recurring contributors to `nixos/modules/services/x11/desktop-managers/plasma5.nix`
@K900 @laalsaas @eduarrrd @lheckemann

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.46, NixOS, 23.11 (Tapir), 23.11.20230819.d680ded`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(aidan): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
```
Note: NixOS configuration is a flake.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250619
