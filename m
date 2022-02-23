From: "cryo28" <cryo28@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireguard module fails to initialize on kernel 5.16.10 with "libchacha20poly1305: Unknown symbol" messages
Date: Wed, 23 Feb 2022 04:13:09 +0000
Message-ID: <161457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161457
X-GitHub-Login: cryo28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I ran `nix-channel --update` and `nixos-rebuild switch` and rebooted. This set of commands brought up an updated linux kernel version (5.16.8 -> 5.16.10). After reboot all wireguard services no longer start with `modprobe: ERROR: could not insert 'wireguard': Unknown symbol in module, or unknown parameter (see dmesg)` in journalctl.

dmesg has the following relevant messages:

```
[ 4513.315022] libchacha20poly1305: Unknown symbol chacha_crypt_arch (err -2)
[ 4513.315118] libchacha20poly1305: Unknown symbol hchacha_block_arch (err -2)
[ 4513.315145] libchacha20poly1305: Unknown symbol chacha_init_arch (err -2)
[ 4513.366373] libchacha20poly1305: Unknown symbol chacha_crypt_arch (err -2)
[ 4513.366485] libchacha20poly1305: Unknown symbol hchacha_block_arch (err -2)
[ 4513.366584] libchacha20poly1305: Unknown symbol chacha_init_arch (err -2)
```


### Steps To Reproduce
Steps to reproduce the behavior:
1. Have any wireguard interface (via systemd service) configured
2. Run `nix-channel --update` and `nixos-rebuild switch` to bring new kernel 5.16.10
3. Reboot and see journalctl/dmesg for wireguard services

### Expected behavior
wireguard module can be loaded correctly by modprobe. wireguard interfaces work as they were prior on version 5.16.8

### Additional context
Not sure if this is a nixos packing or module build issues. I wonder if other folks using wireguard have faced it. 


### Notify maintainers

@nh2 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
root@matchbox ~# nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.16.10, NixOS, 21.11 (Porcupine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336103.40ef692a55b"`
 - channels(aignatyev): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161457
