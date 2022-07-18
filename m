From: "2b" <2b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: initrd-network boot module ignores boot.consoleLogLevel option
Date: Mon, 18 Jul 2022 08:15:56 +0000
Message-ID: <181919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181919
X-GitHub-Login: 2b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Stage 1 boot process shows the `initrd-network` module console output while the `boot.consoleLogLevel` option is set to `0`

### Steps To Reproduce

Set the `boot.consoleLogLevel` option to `0` and enable the `initrd-network` module with a DHCP:

```
boot.consoleLogLevel = 0;
boot.initrd.verbose = false;
boot.initrd.network.enable = true;
boot.kernelParams = [ "quiet" "udev.log_level=3" ];
networking.usePredictableInterfaceNames = false;
networking.interfaces.eth0.useDHCP = true;
```

or with a static IP:

```
boot.consoleLogLevel = 0;
boot.initrd.verbose = false;
boot.initrd.network.enable = true;
networking.usePredictableInterfaceNames = false;
boot.kernelParams = [ "quiet" "udev.log_level=3" "ip=192.168.1.2::192.168.1.1:255.255.255.0::eth0:none" ];
```
### Expected behavior

No Stage 1 console messages from the `initrd-network` module on the boot screen.

### Additional context

It looks like the `initrd-network` module is initializing before the [kernel.printk sysctl variable](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/system/boot/kernel.nix#L272) is set.

### Notify maintainers

@rnhmjoj @fpletz @edolstra @abbradar

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.53, NixOS, 22.05 (Quokka), 22.05.1711.c06d5fa9c60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

```console
[user@system:~]$ cat /proc/cmdline
initrd=\efi\nixos\wr51jz9xw8i333yazhdcl31125g2rhpa-initrd-linux-5.15.53-initrd.efi init=/nix/store/1l4dygf9qwzd50sfscw61nkxm56i5cal-nixos-system-nixos-22.05.1711.c06d5fa9c60/init quiet udev.log_level=3 nohibernate splash loglevel=0 net.ifnames=0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181919
