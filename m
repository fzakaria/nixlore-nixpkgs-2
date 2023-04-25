From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luksroot: Detaching yubikey during the process removes the passphrase
Date: Tue, 25 Apr 2023 13:46:36 +0000
Message-ID: <228141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228141
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Boot process provided by luksroot is not an instant process, and depends on the Yubikey being present multiple times during the process. Specifically there's the initial two-factor passphrase that does `luksOpen` and later there's part that does `luksChangeKey`. Between these steps is multiple seconds long process that generates the new salt:

https://github.com/NixOS/nixpkgs/blob/327b0cff7aedc20a148d245b1182f43800acc1f5/nixos/modules/system/boot/luksroot.nix#L337-L368

If Yubikey is detached before this second call, line 352  results in empty `new_response` variable. This is then used in lines 355/357, where passing empty `$new_response` causes `pbkdf2-sha512` to segfault. This results in `new_k_luks` being empty as well. In line 361 this empty string is passed to `luksChangeKey`. Instead of failing, this is a valid cryptsetup call that tells it to replace the current key with an empty one. The logic then proceeds to write the `new_salt` to the file, resulting in mismatch between challenge written to the disk and the actual LUKS key.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a setup that uses `boot.initrd.luks.devices.<name>.yubikey.storage.path` (e.g. using https://nixos.wiki/wiki/Yubikey_based_Full_Disk_Encryption_(FDE)_on_NixOS )
2. Boot up the system with Yubikey attached, write your password if you have one.
3. Detach your Yubikey once you see the text `Gathering entropy for new salt (please enter random keys to generate entropy if this blocks for long)...`
If you did it fast enough should see the segfault happen in couple seconds and LUKS passphrase is changed to an empty string.

### Expected behavior
LUKS key should not be updated and user should be notified that the key was likely detached during the process. (Similar to line 367)

### Additional context
#210329 was the closest issue about this that I could find and they weren't kidding. The process is indeed quite prone to errors, luckily in this case it was possible to track the steps and figure out what exactly went wrong and no data was lost. Also worth mentioning that as this still requires user to input their correct password in the previous step it's not a security issue.

### Notify maintainers

(No maintainers listed, but using list of people who were reviewers on the previous PR that touched the process)

@ck3d
@danielfullmer
@RaitoBezarius
@ElvishJerricco

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.7, NixOS, 22.11 (Raccoon), 22.11.20230322.9ef6e77`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228141
