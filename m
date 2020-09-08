From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-boot: Cannot run nixos-rebuild switch
Date: Tue, 08 Sep 2020 08:17:33 +0000
Message-ID: <97433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97433
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After updating to the latest nixos-unstable (a31736120c5de6e632f5a0ba1ed34e53fc1c1b00), I can no longer run `nixos-rebuild switch`. Here is the traceback:
```
Traceback (most recent call last):
  File "/nix/store/1l11d4mqg6kgw90cv8lav8qiijasmsdk-systemd-boot-builder.py", line 256, in <module>
    main()
  File "/nix/store/1l11d4mqg6kgw90cv8lav8qiijasmsdk-systemd-boot-builder.py", line 203, in main
    sdboot_status = subprocess.check_output(["/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/bin/bootctl", "--path=/boot", "status"], universal_newlines=True)
  File "/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/subprocess.py", line 411, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
  File "/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/subprocess.py", line 512, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/bin/bootctl', '--path=/boot', 'status']' returned non-zero exit status 1.
warning: error(s) occurred while switching to the new configuration
```
The reason why `bootctl status` returns 1 is in [src/boot/bootctl.c line 1256](https://github.com/systemd/systemd-stable/blob/ae366f3acbc1a45504e9875099b17a7e1a221d03/src/boot/bootctl.c#L1256), which happens because my laptop is too old to have the efi variable `OsIndicationsSupported`.

I don't know if it is the correct behavior for `bootctl` to return an error in this case or not, but it certainly should not stop me from being able to run `nixos-rebuild switch`.

**To Reproduce**
Steps to reproduce the behavior:
1. Setup an older laptop (e.g. an x220) to use NixOS with UEFI
2. Run `nixos-rebuild switch` with the newest `nixos-unstable` channel.

**Expected behavior**
`nixos-rebuild switch` should work even on older UEFI systems.

**Additional context**
This code was introduced in June in #90386.

I managed to switch to the new configuration by running `nixos-rebuild build && NIXOS_INSTALL_BOOTLOADER=1 ./result/bin/switch-to-configuration switch`.

**Notify maintainers**

@flokli @danielfullmer

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.62, NixOS, 20.09.20200907.a317361 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20200829_f156513`
 - nixpkgs: `/nix/store/8jdcp4ilj7h4swa89w9c9hxyl78qa5ia-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97433
