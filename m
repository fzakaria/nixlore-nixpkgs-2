From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.loader.efi.efiSysMountPoint doesn't work as expected
Date: Mon, 21 Jun 2021 22:53:17 +0000
Message-ID: <127727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127727
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

GRUB says it installs into boot.loader.efi.efiSysMountPoint when the install script is run but actually installs itself into /boot which is no bueno because that's not my ESP.

systemd-boot installs itself into efiSysMountPoint as expected but also puts the kernels and initrds on it which is bad again because my ESP is only 100M (thanks M$).

This leaves no way to have a separate ESP and boot partition which is essential for dual boot with Windows.

**Expected behavior**
A clear and concise description of what you expected to happen.

Boot loaders should go into boot.loader.efi.efiSysMountPoint and the kernels etc. should go into /boot/ (or, even better, a user-specified location)

**Additional context**
Add any other context about the problem here.

While we're at it we might want to look into making systemd-boot and GRUB share the same initrds and kernels because activating both duplicates them currently.

**Notify maintainers**

@nh2 @samueldr

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127727
