From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild switch` fails but `nixos-install` succeeds (on separate root partition)
Date: Sun, 12 Sep 2021 16:39:29 +0000
Message-ID: <137547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137547
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have a system with the boot partition on an SSD and the root partition on an NVMe drive (because the BIOS won't see the NVMe drive).  Using `nixos-install` from a USB installer produces a bootable system but running
`nixos-rebuild switch` on the system itself produces a system which fails in GRUB complaining about the NVMe partition not being found.

`/boot` is defined as a filesystem in configuration.nix and appears in the `mount` output as a distinct mountpoint.  When running `nixos-install` from the installer I mount the NVMe partition as `/` and the SSD as `/boot`.

`boot.loader.grub.device` is set to the SSD device.

The only error-like output I get (from both `nixos-install` and `nixos-rebuild`) is:
```
/nix/store/ans1sx2wjbw65vpjlp3yzfy8yplhi5wj-grub-2.06-rc1/sbin/grub-install: warning: cannot open directory `/nix/store/ans1sx2wjbw65vpjlp3yzfy8yplhi5wj-grub-2.06-rc1/share/locale': No such file or directory.
```
### Steps To Reproduce
As above, but probably difficult without similar hardware.

### Expected behaviour
Bootable system via both methods.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.130, NixOS, 21.05.1510.a165aeceda9 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/137547
