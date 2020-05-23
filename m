From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: CONFIG_MOUSE_ELAN_I2C_SMBUS=y
Date: Sat, 23 May 2020 02:59:11 +0000
Message-ID: <88646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88646
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Without [`CONFIG_MOUSE_ELAN_I2C_SMBUS`](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/input/mouse/Kconfig?h=v5.6#n294), the kernel [warns](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/input/mouse/elantech.c?h=v5.6#n2052)

`psmouse serio1: elantech: The touchpad can support a better bus than the too old PS/2 protocol. Make sure MOUSE_PS2_ELANTECH_SMBUS and MOUSE_ELAN_I2C_SMBUS are enabled to get a better touchpad experience.`

and it is quite correct, at least on this laptop (ThinkPad Yoga 14 20FY), where `CONFIG_MOUSE_ELAN_I2C_SMBUS=y` in conjunction with `boot.extraModprobeConfig="options psmouse elantech_smbus=1"` are necessary to eliminate an annoying [sticky touchpad button issue](https://bugs.freedesktop.org/show_bug.cgi?id=98733).

`CONFIG_MOUSE_ELAN_I2C_SMBUS` is enabled in [Arch](https://git.archlinux.org/svntogit/packages.git/tree/trunk/config?h=packages/linux), [CentOS](https://git.centos.org/rpms/kernel/blob/c8/f/SOURCES/kernel-x86_64.config), [Fedora](https://src.fedoraproject.org/rpms/kernel/blob/master/f/kernel-x86_64-fedora.config), and [Ubuntu](https://kernel.ubuntu.com/git/ubuntu/ubuntu-focal.git/tree/debian.master/config/config.common.ubuntu). ([Debian](https://salsa.debian.org/kernel-team/linux/blob/master/debian/config/config) lacks its prerequisite `CONFIG_MOUSE_ELAN_I2C` entirely.)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88646
base-commit: 55258867b922839d8349a2483ceeecf81703907c
