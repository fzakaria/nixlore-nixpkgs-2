From: "jalbstmeijer" <jalbstmeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: install generated boot.initrd.secrets not working with nixos-rebuild build-vm
Date: Wed, 02 Aug 2023 18:42:49 +0000
Message-ID: <246835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246835
X-GitHub-Login: jalbstmeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This command
```
nixos-rebuild build-vm --flake '.#'
```
fails with
```
error:
       Failed assertions:
       - boot.loader.initrd.secrets values must be unquoted paths when
       using a bootloader that doesn't natively support initrd
       secrets, e.g.:

         boot.initrd.secrets = {
           "/etc/secret" = /path/to/secret;
         };

       Note that this will result in all secrets being stored
       world-readable in the Nix store!
```

Although the boot.initrd.secrets  is just the default generated during install of NixOS 23.05.
Also the error is mentioning "boot.loader.initrd.secrets" instead of "boot.initrd.secrets".

```
  boot.initrd.secrets = {
    "/crypto_keyfile.bin" = null;
  };
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. run: nixos-rebuild build-vm --flake '.#'
2. see error

### Expected behavior

A VM image build.

### Additional context
Commenting the boot.initrd.secrets config makes build-vm work again, but causes issues on the system after kernel upgrade.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.42, NixOS, 23.05 (Stoat), 23.05.20230801.bd836ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246835
