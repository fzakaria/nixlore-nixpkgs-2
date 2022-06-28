From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vaultwarden: Insecure permissions of files in state directory
Date: Tue, 28 Jun 2022 06:52:50 +0000
Message-ID: <179415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179415
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The service vaultwarden creates a state directory `/var/lib/bitwarden_rs`. After creation, the state directory and all files in it (including the sqlite database) are world readable. Since the point of vaultwarden is to store sensitive information, this seems like a bad choice.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable the vaultwarden service (`services.vaultwarden`)
2. Check permissions of  `/var/lib/bitwarden_rs`

### Expected behavior
All files in the directory `/var/lib/bitwarden_rs` (except for possibly `rsa_key.pub.pem` should have permissions 0600.

### Notify maintainers

@K900 @ncfavier @pennae @dywedir @alarsyo

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179415
