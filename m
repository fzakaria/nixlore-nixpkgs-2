From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam fails to install on fresh build on nixos 21.05 and on nixos unstable
Date: Tue, 23 Nov 2021 01:14:22 +0000
Message-ID: <147075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147075
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to install steam on a fresh NixOS install, whether it be 21.05 or nixos-unstable, fails to properly build/install

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...  Install a fresh copy of NixOS 21.05.  (This is the config I used)
```
  # import hardware-configuration
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  time.timeZone = "America/Los_Angeles";
  networking.useDHCP = false;
  networing.interfaces.enp6s18.useDHCP = true;
  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    font = "Lat2-Terminus16";
    keyMap = "uk";
  };
  environment.systemPackages = with pkgs; [
    vim
    wget
    firefox
  ];
  services.xserver.enable = true;
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;
  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "21.05";
```
2. ... Add `programs.steam.enable = true`
3. ... Run `nixos-rebuild switch`

### Expected behavior
Steam should be installed

### Screenshots
```
building Nix...
building the system configuration...
these 32 derivations will be built:
  /nix/store/z8npv8fdpbd9af9zxp4grrx88xzdm9w5-steam-runtime-0.20210906.1.drv
  /nix/store/6y4ql28rfk46iizsg3ryrdxf7vj97fyz-steam-runtime-wrapped.drv
  /nix/store/j7hakkljiwpi1r98il75k37kj51q5a6m-steam-run-usr-target.drv
  /nix/store/0ywlbs5dnhqhd32c0s8ppyqhjjjvzq0d-steam-runtime-0.20210906.1.drv
  /nix/store/bx29rbcawn1wadki3l6vs9w4mjinnrz1-steam-runtime-wrapped.drv
  /nix/store/x5mydamc57x9injs91rkj5xyiar27qng-steam-run-usr-multi.drv
  /nix/store/fnk9ywlp987hwr3iqx4xgbsvy218dcw2-steam-run-fhs.drv
  /nix/store/72692vp5n1x8k1wx45rq1n4d847678yx-steam-run.drv
  /nix/store/0799q31c2nyqzlzgqgfhbz0fjjvs5j4i-steam-run.drv
  /nix/store/kn7zarqrvaj3vr52j3swncjix16mg7is-steam-usr-multi.drv
  /nix/store/qahwpsys254z63rdsrwlizzvfvic498d-steam-original-1.0.0.73.drv
  /nix/store/mkpf0yapa0djva5jmw9whszx5ad0kdmi-steam-usr-target.drv
  /nix/store/w58i50kvfksnvnfyv30na7rz52dcpknb-steam-fhs.drv
  /nix/store/k4y6v71allpn0pjwsiif9cdqpr1l6haw-steam.drv
  /nix/store/jb9pllwvh0binqvz606x14cpwyl47909-steam.drv
  /nix/store/ycm758wm33psqxh8my1vccyi82dkr6z6-system-path.drv
  /nix/store/7srlvdg9406cqfcmr2cgz67z8iqgrv4w-dbus-1.drv
  /nix/store/imdsg0qbv7a4jrzwpydardsv7yym6zm1-unit-dbus.service.drv
  /nix/store/2k9d0yh7r7hj78fl0h3dq2m36m3hysfh-user-units.drv
  /nix/store/3wlw6vgqmhbhw30w10v9pbl8zv0b3nxl-unit-systemd-fsck-.service.drv
  /nix/store/6infvz618fxm15k6l0r7i9m4hcqhmlhk-hwdb.bin.drv
  /nix/store/6s2s83vkkcgc6xa7skb1wz3vhyy8zdxk-etc-environment.drv
  /nix/store/73ycghw0y6is0hjl01f61qg6r0jhq9ik-unit-dbus.service.drv
  /nix/store/dcp9yicgah5xnxdhdd1cn1hg4c54iqv7-unit-systemd-udevd.service.drv
  /nix/store/kkr2arc0k420lhciagqq839zkd44f15z-unit-polkit.service.drv
  /nix/store/xm0fi1axzz3a40gw2n4p09rnkg9c8wy2-unit-accounts-daemon.service.drv
  /nix/store/ijbsbqr3hjfvffz8hlkaw46czdjijkjp-system-units.drv
  /nix/store/rnh1a7xkpzpdn0xb76iqz1ir9c81s82d-set-environment.drv
  /nix/store/jicnzplknsn9bbak738vivxzikycq8ld-etc-profile.drv
  /nix/store/rkkk4spb5zhar70kxdp8gkqblz5yggg4-udev-rules.drv
  /nix/store/c3i9plkd9g2xhbkbjs0dz00p7aq04ms6-etc.drv
  /nix/store/dghgzf5339nniq124246737q3ak1zpqp-nixos-system-nixos-21.11pre333218.263ef4cc414.drv
building '/nix/store/qahwpsys254z63rdsrwlizzvfvic498d-steam-original-1.0.0.73.drv'...
building '/nix/store/0ywlbs5dnhqhd32c0s8ppyqhjjjvzq0d-steam-runtime-0.20210906.1.drv'...
building '/nix/store/z8npv8fdpbd9af9zxp4grrx88xzdm9w5-steam-runtime-0.20210906.1.drv'...
unpacking sources
unpacking source archive /nix/store/cspawphfc4pzhvhzsbg65scnk00lfd5p-steam_1.0.0.73.tar.gz
source root is steam-launcher
setting SOURCE_DATE_EPOCH to timestamp 1636473790 of file steam-launcher/client-versions.json
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/svxmj4xahyjqq4lciisvgi1fwl5bxpdd-bash-5.1-p8/bin/bash DESTDIR=\$\(out\) PREFIX=
Run steam with "./steam" or install it with "sudo make install"
installing
install flags: SHELL=/nix/store/svxmj4xahyjqq4lciisvgi1fwl5bxpdd-bash-5.1-p8/bin/bash DESTDIR=\$\(out\) PREFIX= install
install -d -m 755 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/bin/
install -d -m 755 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/lib/steam/steam_launcher/
install -p -m 755 bin_steam.sh /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/lib/steam/
install -p -m 755 bin_steamdeps.py /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/lib/steam/
install -p -m 644 steam_launcher/__init__.py /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/lib/steam/steam_launcher/
install -p -m 644 steam_launcher/launcherutils.py /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/lib/steam/steam_launcher/
ln -fns /lib/steam/bin_steam.sh /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/bin/steam
ln -fns /lib/steam/bin_steamdeps.py /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/bin/steamdeps
install -d -m 755 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/doc/steam/
install -p -m 644 README steam_subscriber_agreement.txt /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/doc/steam/
install -d -m 755 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/man/man6/
install -m 644 steam.6 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/man/man6/
install -d -m 755 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/icons/hicolor/16x16/apps/
install -p -m 644 icons/16/steam.png /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/icons/hicolor/16x16/apps/
install -d -m 755 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/icons/hicolor/24x24/apps/
install -p -m 644 icons/24/steam.png /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/icons/hicolor/24x24/apps/
install -d -m 755 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/icons/hicolor/256x256/apps/
install -p -m 644 icons/256/steam.png /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/icons/hicolor/256x256/apps/
install -d -m 755 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/icons/hicolor/32x32/apps/
install -p -m 644 icons/32/steam.png /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/icons/hicolor/32x32/apps/
install -d -m 755 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/icons/hicolor/48x48/apps/
install -p -m 644 icons/48/steam.png /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/icons/hicolor/48x48/apps/
install -d -m 755 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/pixmaps/
install -p -m 644 icons/48/steam.png /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/pixmaps/
install -p -m 644 icons/48/steam_tray_mono.png /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/pixmaps/steam_tray_mono.png
install -d -m 755 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/lib/steam/
install -p -m 644 bootstraplinux_ubuntu12_32.tar.xz /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/lib/steam/
install -d -m 755 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/applications/
install -d -m 755 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/lib/steam/
# If we create a desktop symlink in /share/applications/, the md5sum deb file
# will not contain an entry for it and appstream-generator will complain that
# the package is missing the desktop file. Instead we place the real file in
# /share/applications/ and create a symlink in /lib/steam
install -p -m 644 steam.desktop /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/applications/
ln -fns /share/applications/steam.desktop /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/lib/steam/
install -d -m 755 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/metainfo/
install -p -m 644 com.valvesoftware.Steam.metainfo.xml /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/share/metainfo/
if [ -d /etc/apt ]; then \
        install -d -m 755 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/etc/apt/sources.list.d/; \
        install -p -m 644 steam.list /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/etc/apt/sources.list.d/; \
        install -d -m 755 /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/etc/apt/trusted.gpg.d/; \
        install -p -m 644 steam.gpg /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73/etc/apt/trusted.gpg.d/; \
fi
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n4d3msg4hr4i7q0k79idbdnb3wkfv9ka-steam-original-1.0.0.73
error: builder for '/nix/store/0ywlbs5dnhqhd32c0s8ppyqhjjjvzq0d-steam-runtime-0.20210906.1.drv' failed due to signal 11 (Segmentation fault)
error: 1 dependencies of derivation '/nix/store/bx29rbcawn1wadki3l6vs9w4mjinnrz1-steam-runtime-wrapped.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x5mydamc57x9injs91rkj5xyiar27qng-steam-run-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kn7zarqrvaj3vr52j3swncjix16mg7is-steam-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w58i50kvfksnvnfyv30na7rz52dcpknb-steam-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fnk9ywlp987hwr3iqx4xgbsvy218dcw2-steam-run-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/72692vp5n1x8k1wx45rq1n4d847678yx-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k4y6v71allpn0pjwsiif9cdqpr1l6haw-steam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0799q31c2nyqzlzgqgfhbz0fjjvs5j4i-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ycm758wm33psqxh8my1vccyi82dkr6z6-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dghgzf5339nniq124246737q3ak1zpqp-nixos-system-nixos-21.11pre333218.263ef4cc414.drv' failed to build
```

### Additional context
I also switched the channel to nixos-unstable, updated, upgraded, rebooted, and I have the same problem  (In fact, this paste is from unstable, not 21.05)

### Notify maintainers
@jagajaga @jonringer 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.80, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11pre333218.263ef4cc414"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147075
