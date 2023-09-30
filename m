From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE wallet doesn't unlock on SDDM
Date: Sat, 30 Sep 2023 23:20:38 +0000
Message-ID: <258296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258296
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Same issue as #87945 #101904.

Enabling kwallet with `security.pam.services.sddm.enableKwallet = true;` doesn't work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install 23.05 Plasma
2. Add `security.pam.services.sddm.enableKwallet = true;` to configuration.nix and rebuild
3. Go to KDE Wallet ->Select wallet to use as default -> New -> Classic -> blowfish -> enter the same password as your user password (set the wallet name to kdewallet)
4. Create a wallet
5. Reboot
6. Access the wallet: connect to a wifi network (or on VM go to KDE Wallet -> Launch Wallet Manager -> Open

### Expected behavior
After having a wallet set up with the pam service, when accessing the wallet, it shouldn't prompt for a password.

### Screenshots
![Untitled](https://github.com/NixOS/nixpkgs/assets/29818440/c0537e5b-a8d8-4596-a883-e9911c0e4191)

### Additional context
Starting KWalletManager from GUI will close without opening a window.
These commands segfault:
```console
$ kwalletd5
Segmentation fault (core dumped)

$ kwalletmanager5 
Segmentation fault (core dumped)
```
### Notify maintainers
@FRidh @ttuegel

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.3881.5cfafa12d573`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258296
