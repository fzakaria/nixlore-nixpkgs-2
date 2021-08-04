From: "notfed" <notfed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (luksroot.nix) Provide a way to override the passphrase prompt
Date: Wed, 04 Aug 2021 14:35:49 +0000
Message-ID: <132669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132669
X-GitHub-Login: notfed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When booting into an encrypted root partition, NixOS uses this passphrase prompt:

```
echo -n "Passphrase for ${dev.device}: "
```
(See [luksroot.nix, line 163](https://github.com/NixOS/nixpkgs/blob/4670c25e3d078ad1feb378dbaae20a2df0a1edec/nixos/modules/system/boot/luksroot.nix#L163).)

And in my case my device is (for example) `/dev/disk/by-partuuid/f89e123d-84d3-4e62-aaa8-4fd648665b20`. So I'm getting this prompt:

```
Passphrase for /dev/disk/by-partuuid/f89e123d-84d3-4e62-aaa8-4fd648665b20: 
```

Ok, so what's my problem with this? Aside from it being long and unwieldly, it uniquely correlates my harddrive to myself from anyone who's grabbed a screenshot or camera footage of me booting my computer. I encrypt my hard drive so that if I lose it, I can forget about it and I don't have to worry about it being traced back to me (e.g., from a stalker or insane person). But this UUID is visible on my screen, and is also available unencrypted on my disk.  

Also: the reason I use `/dev/disk/by-partuuid/...` is to uniquely identify my root partition. I don't think  `/dev/sda2`-style paths are acceptable, because they change. I don't think using `/dev/disk/by-partlabel/...` solves the problem because (1) if my label is too unique, it brings us back to the problem statement and (2) if my label is non-unique, it violates my desire to uniquely identify my root partition.

I realize this is paranoid, but encryption is all about paranoia. It also seems pretty trivial to fix: add an option to override the passphrase prompt.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install NixOS with a LUKS-encrypted root volume
2. Boot
3. Observe the "Passphrase for ${dev.device}: " prompt

### Expected behavior
It would be nice to have an option to override the passphrase prompt. For example:

```
boot.initrd.luks.passphrasePrompt = "Passphrase: ";
````
But, upon inspection, the device name actually gets spit out in many places, so:
```
boot.initrd.luks.passphrasePrompt = "Passphrase: ";
boot.initrd.luks.verifyingPassphrasePrompt = "Verifying passphrase...";
boot.initrd.luks.deviceUnavailableMessage = "Root device is unavailable.";
boot.initird.luks.pinForGpgMessage = "PIN for GPG Card associated with root device: "
...
```
But, since the above is clearly blowing up to too many strings, maybe something like this will do:
```
boot.initrd.luks.maskedDeviceName = "(root device)";
...
```
...which can be spit out instead of the actual device name. 

(And if users need to decrypt multiple partitions upon boot...I don't know. They can simply not use this feature.)

Maintainer information:
```yaml
module: luksroot.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132669
