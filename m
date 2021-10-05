From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-boot-builder.py can't deal with versions of the form major.minor
Date: Tue, 05 Oct 2021 23:21:50 +0000
Message-ID: <140686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140686
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`bootctl status` shows this for me:
```
Available Boot Loaders on ESP:
          ESP: /boot (/dev/disk/by-partuuid/4491941f-d624-45fe-bd5f-3da695baf5ed)
         File: └─/EFI/systemd/systemd-bootx64.efi (systemd-boot 249.4)
         File: └─/EFI/BOOT/BOOTX64.EFI (systemd-boot 249.4)
```
When I try to upgrade my system, I get the error “could not find any previously installed systemd-boot”. This is because the `systemd-boot-builder.py` script can't deal with systemd-boot versions with a minor version appended to it, since the regex is `\d+`:

https://github.com/NixOS/nixpkgs/blob/7882b7fa236d3f96836966a6bd2a4c3c3333f1a5/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L221-L229

Fixing this is not quite straightforward sadly, since the version is later used for comparison, so fixing this requires adding support for proper major/minor version comparison in this script.

### Notify maintainers

???

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.61, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"vuizvui"`
 - channels(lukas): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/vuizvui/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: boot.loader.systemd-boot
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140686
