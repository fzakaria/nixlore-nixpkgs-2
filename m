From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.networkmanager.enable fails with "Detected unsafe path transition"
Date: Mon, 11 Jan 2021 17:14:39 +0000
Message-ID: <109034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109034
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nixos-rebuild fails when `services.xserver.desktopManager.gnome3.enable` is set to `true`.

**To Reproduce**
Steps to reproduce the behavior:

```
  services.xserver.desktopManager.gnome3.enable = true;
```
Output from `sudo nixos-rebuild switch`
```
...
Detected unsafe path transition /etc → /etc/NetworkManager during canonicalization of /etc/NetworkManager.
reloading the following units: dbus.service, firewall.service
restarting the following units: polkit.service
starting the following units: accounts-daemon.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket
the following new units were started: NetworkManager-dispatcher.service, NetworkManager-wait-online.service, NetworkManager.service, avahi-daemon.service, avahi-daemon.socket, colord.service, cups-browsed.service, cups.service, systemd-hostnamed.service
warning: error(s) occurred while switching to the new configuration
```


**Notify maintainers**
Not sure where "services.xserver.desktopManager.gnome3" is defined...

**Metadata**

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.87, NixOS, 20.09.2538.0cfd08f4881 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2538.0cfd08f4881, nixos-2003-20.03.3324.929768261a3, nixos2003-20.03, nixos2009-20.09.2538.0cfd08f4881, unstable-21.03pre262186.e49e3a756b3"`
 - channels(chris): `"nixos-20.09.2538.0cfd08f4881, nixos-2003-20.03.3324.929768261a3, nixos-latest-2003-20.03, nixos2003-20.03.3324.929768261a3, nixos2009-20.09.2538.0cfd08f4881, unstable2-21.03pre262186.e49e3a756b3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109034
