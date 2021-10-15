From: "seam345" <seam345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LUKS authentication with Yubikey FDE creates a broken key for next boot
Date: Fri, 15 Oct 2021 17:52:03 +0000
Message-ID: <141786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141786
X-GitHub-Login: seam345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Possible to create a broken LUKS authentication, with Yubikey FDE, during bootup.
This prevents you form unlocking with the Yubikey in future boots

### Steps To Reproduce

Prerequisite 
    Follow guide to setup FDE with YubiKey https://nixos.wiki/wiki/Yubikey_based_Full_Disk_Encryption_(FDE)_on_NixOS

Steps to reproduce the behavior:
1. Turn on PC with Yubikey plugged in
2. when prompted for password, unplug Yubikey
3. enter password, shortly after decryption you may briefly see some error messages 
    (due to being unable to get a challenge response from the currently unplugged Yubikey)
4. once computer has finished booting, reboot 
5. Attempt to boot again with Yubikey to unlock FDE, you will find your password nolonger works.
    This is due to a new salt + iterations replacing the old one when the system never got a response 
    from the Yubikey, making it impossible to unlock your drive with the Yubikey

### Expected behavior

If it fails to get response from Yubikey do not reset the salt + iterations.


### Additional context

I have created a fix on [branch](https://github.com/seam345/nixpkgs/commit/6155b140aad04797ec6be6db9c20aa756dc6af99) from master ready for a PR, happy to amend or try a new approach. Can test changes on my 21.05 machine. 

I haven't looked into it but from manually setting the crypt key I'm fairly sure setting the crypt key fails (outputs an error)
when something was wrong with the key, so I'm quite surprised the if statement [here](https://github.com/NixOS/nixpkgs/blob/e435302d702e75682b5bb2907337e00e84add3aa/nixos/modules/system/boot/luksroot.nix#L333) doesn't prevent saving the salt+iterations.
Maybe it just doesn't change the exit code, happy to look into it but I am unsure when I will get time to.

### Notify maintainers

Not totally sure who the maintainers are, the original commit is https://github.com/NixOS/nixpkgs/commit/09f9af17b46c8c6dad4df82214afa9f0b15af3b9 
by @MoritzMaxeiner 


### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`  
- host os: `Linux 5.10.37, NixOS, 21.05.git.ea6d78ae4a6M (Okapi)`  
- multi-user?: `yes`  
- sandbox: `yes`  
- version: `nix-env (Nix) 2.4pre20210503_6d2553a`  
- channels(root): `"nixos-21.05.3367.fd8a7fd07da"`  
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
    boot.loader.systemd-boot.enable = true;  
    boot.loader.efi.canTouchEfiVariables = true;  
  
    boot.initrd.kernelModules = [ "vfat" "nls_cp437" "nls_iso8859-1" "usbhid" ];  
    boot.initrd.luks.yubikeySupport = true;  
    boot.initrd.luks.devices
```

Hope I filled everything out correctly, bit new to nix not really sure what modules and attributes are

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141786
