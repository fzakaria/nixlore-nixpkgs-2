From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using just boot.binfmt.emulatedSystems leads to systemd errors
Date: Thu, 15 Jul 2021 07:47:03 +0000
Message-ID: <130249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130249
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Using `boot.binfmt.emulatedSystems` in my otherwise working config leads to errors with services.

**To Reproduce**
Steps to reproduce the behavior:
1. use https://github.com/Mic92/nixos-shell and add `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];`
2. run `NIX_PATH=nixpkgs=http://nixos.org/channels/nixpkgs-unstable/nixexprs.tar.xz nix-shell --run "make test"`
3. Observe the output starting with the line `Welcome to NixOS 21.11 (Porcupine)!`

**Expected behavior**
Any systemd services including `binfmt` should start fine.

**Screenshots**
![grafik](https://user-images.githubusercontent.com/123878/125743878-a3ce3266-2da3-4883-baef-c73c194a2662.png)

In the end the process hangs (can be disrupted using `Ctrl-a c` and then typing `quit`):
![grafik](https://user-images.githubusercontent.com/123878/125744219-7cc45480-dd9b-4241-8428-82e3d72e35d9.png)

**Additional context**
Blind guess, does it relate to 4e2715934e2c995554c5d70fe4eea12716425480 ?
Sadly IDK how to provide values other than `boot.binfmt.registrations = {};` to test on that end. Also that was not required in earlier revisions.

When I revert 4e2715934e2c995554c5d70fe4eea12716425480 manually and restart nixos-shell with that change I still get
```
~/nixos-shell-14-07-2021]# systemctl status systemd-binfmt.service
● systemd-binfmt.service - Set Up Additional Binary Formats
     Loaded: loaded (/nix/store/ss3pnkjknb8bc9ljdyy9wn00n0y7bxhp-systemd-247.6/example/systemd/system/systemd-binfmt.service; enabled;>
    Drop-In: /nix/store/0108jpaj7q9di3px8jripvmk4cskjq4g-system-units/systemd-binfmt.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Thu 2021-07-15 08:18:05 UTC; 5min ago
       Docs: man:systemd-binfmt.service(8)
             man:binfmt.d(5)
             https://www.kernel.org/doc/html/latest/admin-guide/binfmt-misc.html
             https://www.freedesktop.org/wiki/Software/systemd/APIFileSystems
    Process: 468 ExecStart=/nix/store/ss3pnkjknb8bc9ljdyy9wn00n0y7bxhp-systemd-247.6/lib/systemd/systemd-binfmt (code=exited, status=1>
   Main PID: 468 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 164ms

Notice: journal has been rotated since unit was started, output may be incomplete.
```
There is a workaround or is this the supposed usage (https://github.com/t184256/nix-on-droid/wiki/Simple-remote-building#builder, https://github.com/NixOS/nixpkgs/commit/60381b7b11cf268e85dd9f5374c3726edb15c764#diff-f01af0dcd1f1a45fcf0318adbbc9d916556f4822c3f2ec3bf8121a6129006af9) that is (https://github.com/Mic92/nixos-shell/blob/93df1dde693635f2573d584c001cc454dd983a1d/examples/vm.nix as a template)
```nix
{ pkgs, ... }: {
# sample examples/vm.nix
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelModules = [ "kvm-intel" ];
  services.openssh.enable = true;
  boot.binfmt.emulatedSystems = [ "aarch64-linux" ];
  boot.binfmt.registrations.aarch64 = {
    interpreter = "${pkgs.qemu_full}/bin/qemu-system-aarch64";
    magicOrExtension = ''\x7fELF\x02\x01\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x02\x00\xb7\x00'';
    mask = ''\xff\xff\xff\xff\xff\xff\xff\x00\xff\xff\xff\xff\xff\xff\x00\xff\xfe\xff\xff\xff'';
  };
  nix.extraOptions = ''
    extra-platforms = aarch64-linux
    trusted-users = root builder
  '';
  nix.sandboxPaths = [ "/run/binfmt/aarch64=${pkgs.qemu_full}/bin/qemu-system-aarch64" ];
}
```
**Notify maintainers**

@matthewbauer friendly ping.
@Mic92 friendly ping as I used nixos-shell.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-19041-Microsoft, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(dkahlenberg): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/hgpq4rk8nlp2bvygy54vn2gyh9gn7svx-nixexprs.tar.xz`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130249
