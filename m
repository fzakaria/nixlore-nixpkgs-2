From: "bakhtiyarneyman" <bakhtiyarneyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.zfs.requestEncryptionCredentials is not honored
Date: Sun, 14 May 2023 05:57:08 +0000
Message-ID: <231789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231789
X-GitHub-Login: bakhtiyarneyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When `boot.zfs.requestEncryptionCredentials` is a non-empty list of datasets which does not include any datasets in `mypool`, the script for `zfs-import-mypool` services still attempts to decrypt `mypool`. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. `echo "testtest\ntesttest" | sudo zfs create -o encryption=on -o keylocation=prompt -o keyformat=passphrase testpool/test`
2. `zfs = { extraPools = "testpool", requestEncryptionCredentials = [ "rpool/dataset" ] };`
5. Reboot
6. See that we are prompted to enter the passphrase. 

### Expected behavior
The pools should be imported, and no passphrase should be asked for. This is useful for making the pool available for backups on an untrusted machine.

### Additional context
This check seems wrong. It compares the `requestEncryptionCredentials` to an empty list. It seems that the correct thing to do is to move this check into the while loop, and see if the dataset returned by `getKeyLocations` either matches any dataset within the  `requestEncryptionCredentials` list or is a child of any pool within the `requestEncryptionCredentials` list. This would require partially undoing the last commit that unlifted the check logic from bash to nix. 

https://github.com/NixOS/nixpkgs/blob/897876e4c484f1e8f92009fd11b7d988a121a4e7/nixos/modules/tasks/filesystems/zfs.nix#L106

### Notify maintainers

@ElvishJerricco 

### Metadata
```
 ~  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.27, NixOS, 22.11 (Raccoon), 22.11.20230508.7629f9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(bakhtiyar): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231789
