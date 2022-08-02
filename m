From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chaining luks mounts with one passphrase followed by keyfile devices doesn't work out of the box
Date: Tue, 02 Aug 2022 18:25:10 +0000
Message-ID: <184869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184869
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The goal is to mount one luks device first that contains a key-file on the filesystem to unlock other luks devices.
When simply setting `boot.initrd.luks.devices.<name>.keyFile` to the absolute path to the key-file on the mounted filesystem, the key-file is never found.

### Steps To Reproduce

Since this is about booting, I'm not sure what's the best way to go about it.

Let's assume there are 2 encrypted devices with UUIDs `first-uuid` and `data-uuid`.

Add this configuration to `configuration.nix`
```nix
fileSystems."/mnt/first" ={ 
    device = "/dev/mapper/crypt_first";
    fsType = "btrfs";
};
fileSystems."/mnt/data" =
{ 
    device = "/dev/mapper/crypt_mnt_data";
    fsType = "btrfs";
};

boot.initrd.luks.devices."crypt_first".device = "/dev/disk/by-uuid/first-uuid";
boot.initrd.luks.devices."crypt_mnt_data" = {
    device = "/dev/disk/by-uuid/data-uuid";
    keyFile = "/mnt/first/.key";

};
```
### Expected behavior

The system should boot after entering the password to `first-uuid`. `data-uuid` should be mounted after `first-uuid`

### Screenshots

`-`

### Additional context

By manually mounting `/dev/mapper/crypt_first` (aka `first-uuid`), it does work, but this would have to be repeated `n`-times, where `n` is the number of devices using the key-file.
```nix
boot.initrd.luks.devices."crypt_mnt_data".preOpenCommands = ''
    mkdir /mnt/first
    mount /dev/mapper/crypt_first /mnt/first
'';
```
Also, notice that `first-uuid` has to be mapped in such a way that it comes first before all other encrypted devices. Here it's `
boot.initrd.luks.devices."crypt_first".device`, which comes before `boot.initrd.luks.devices."crypt_mnt_data"`. Otherwise it tries to mount the filesystem with the keyfile first and gets a kernel panic

![kernel-panic](https://user-images.githubusercontent.com/2829538/182447109-8ded1f9c-930e-4116-87f9-0f2d78b6ddd8.jpeg)

### Notify maintainers

@dasJ @edolstra @abbradar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.58, NixOS, 22.05 (Quokka), 22.05.2123.ede02b4ccb1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184869
