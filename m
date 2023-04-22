From: "RMTT" <RMTT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt: should delay libvirtd service?
Date: Sat, 22 Apr 2023 15:17:25 +0000
Message-ID: <227636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227636
X-GitHub-Login: RMTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When libvirtd started, there are some errors in the log:
```
Apr 22 23:06:51 mtspc .libvirtd-wrapp[2021]: internal error: Missing udev property 'ID_VENDOR_ID' on '1-5.4'
Apr 22 23:06:51 mtspc .libvirtd-wrapp[2021]: internal error: Missing udev property 'ID_VENDOR_ID' on '1-6'
Apr 22 23:06:51 mtspc .libvirtd-wrapp[2021]: internal error: Missing udev property 'ID_VENDOR_ID' on '1-6.2'
Apr 22 23:06:51 mtspc .libvirtd-wrapp[2021]: internal error: Missing udev property 'ID_VENDOR_ID' on 'usb2'
Apr 22 23:06:51 mtspc .libvirtd-wrapp[2021]: internal error: Missing udev property 'ID_VENDOR_ID' on 'usb3'
Apr 22 23:06:51 mtspc .libvirtd-wrapp[2021]: internal error: Missing udev property 'ID_VENDOR_ID' on '3-5'
```
This is because libvirtd started before systemd collected USB infos, reference: https://bugzilla.opensuse.org/show_bug.cgi?id=1187555

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable libvirtd: `virtualisation.libvirtd = { enable = true; };`

### Expected behavior
No above errors when libvirtd launched.



### Notify maintainers
@fpletz @globin @lovesegfault

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.11-zen1, NixOS, 23.05 (Stoat), 23.05.20230419.645bc49`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227636
