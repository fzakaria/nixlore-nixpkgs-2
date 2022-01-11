From: "MichaelAkvo" <MichaelAkvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tuxedo-keyboard module isn't loaded after install
Date: Tue, 11 Jan 2022 08:58:51 +0000
Message-ID: <154483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154483
X-GitHub-Login: MichaelAkvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After adding `linuxPackages.tuxedo-keyboard` to `/etc/nixos/configuration.nix` and restarting the kernel modules aren't loaded.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `linuxPackages.tuxedo-keyboard` to `/etc/nixos/configuration.nix`
2. nixos-rebuild switch
3. reboot

### Expected behavior

I should be able to see the installed modules in `lsmod`, however none are loaded.

### Screenshots

\-

### Additional context

```sh
$ uname -a 
Linux nixos 5.10.88 #1-NixOS SMP Wed Dec 22 08:31:00 UTC 2021 x86_64 GNU/Linux

$ nix-store --query --requisites /run/current-system | cut -d- -f2- | sort | uniq | grep tuxedo
tuxedo-keyboard-5.10.88-3.0.8

$ nix-store -q --references /run/current-system/sw | grep tuxedo
/nix/store/hqpj454zzics2vvbywsg3x9w2270wzpp-tuxedo-keyboard-5.10.88-3.0.8

$ find /nix/store/hqpj454zzics2vvbywsg3x9w2270wzpp-tuxedo-keyboard-5.10.88-3.0.8
/nix/store/hqpj454zzics2vvbywsg3x9w2270wzpp-tuxedo-keyboard-5.10.88-3.0.8
/nix/store/hqpj454zzics2vvbywsg3x9w2270wzpp-tuxedo-keyboard-5.10.88-3.0.8/lib
/nix/store/hqpj454zzics2vvbywsg3x9w2270wzpp-tuxedo-keyboard-5.10.88-3.0.8/lib/modules
/nix/store/hqpj454zzics2vvbywsg3x9w2270wzpp-tuxedo-keyboard-5.10.88-3.0.8/lib/modules/5.10.88
/nix/store/hqpj454zzics2vvbywsg3x9w2270wzpp-tuxedo-keyboard-5.10.88-3.0.8/lib/modules/5.10.88/clevo_acpi.ko
/nix/store/hqpj454zzics2vvbywsg3x9w2270wzpp-tuxedo-keyboard-5.10.88-3.0.8/lib/modules/5.10.88/clevo_wmi.ko
/nix/store/hqpj454zzics2vvbywsg3x9w2270wzpp-tuxedo-keyboard-5.10.88-3.0.8/lib/modules/5.10.88/tuxedo_io.ko
/nix/store/hqpj454zzics2vvbywsg3x9w2270wzpp-tuxedo-keyboard-5.10.88-3.0.8/lib/modules/5.10.88/tuxedo_keyboard.ko

$ sudo modprobe tuxedo_keyboard
modprobe: FATAL: Module tuxedo_keyboard not found in directory /run/booted-system/kernel-modules/lib/modules/5.10.88
```

### Notify maintainers

@blanky0230 (@blitz ?)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.334814.04bd2d1a470"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154483
