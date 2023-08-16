From: "VAWVAW" <VAWVAW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/luksboot: yubikey passphrase retries don't work with passphrase reuse
Date: Wed, 16 Aug 2023 10:46:50 +0000
Message-ID: <249511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249511
X-GitHub-Login: VAWVAW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using Yubikey based 2FA for luks unlocking, when you put in the wrong password it says to retry but also reuses the same wrong passphrase resulting in a loop where the same password is tried 3 times and then boot fails.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup Yubikey based FDE following [the wiki](https://nixos.wiki/wiki/Yubikey_based_Full_Disk_Encryption_(FDE)_on_NixOS).
2. Make sure `boot.initrd.luks.reusePassphrases` is true (default).
3. Enter a wrong passphrase during boot.

### Expected behavior
I can retry with another passphrase.

### Screenshots
![IMG_20230816_124032_400-1](https://github.com/NixOS/nixpkgs/assets/94846592/bff119ae-0880-4455-a26e-e2a4207331a4)
![IMG_20230816_123948_504-1](https://github.com/NixOS/nixpkgs/assets/94846592/815b2203-5bf5-4687-8523-16118afa0bde)

### Additional context
In [the unlocking code](https://github.com/NixOS/nixpkgs/blob/bfd953b2c6de4f550f75461bcc5768b6f966be10/nixos/modules/system/boot/luksroot.nix#L287) the passphrase is stored for reuse before verifying it is right and not deleted before the retry where it is reused instead of querying the user.

### Notify maintainers
@winterqt @ncfavier

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.11 (Tapir), 23.11.20230726.c9cf070`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/9kf2q1cd2nqy7azvgvv3bvm3n4mrvmrb-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249511
