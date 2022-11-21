From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs import service does not respect requestEncryptionCredentials being a list
Date: Mon, 21 Nov 2022 09:10:20 +0000
Message-ID: <202164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202164
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
https://github.com/NixOS/nixpkgs/blob/73eab78fd8ece416345ddfa7595cd959e0a45515/nixos/modules/tasks/filesystems/zfs.nix#L142-L144

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `boot.zfs.requestEncryptionCredentials` to a list.
2. Set `boot.zfs.extraPools` (in my case, these are backup pools to which I raw-send encrypted datasets, none of their content is expected to be mounted under normal circumstances).
3. The boot process still requests the keys for datasets that are not in the list from step 1.

### Expected behavior
I should only ever see decryption prompts for datasets that I want decrypted.

### Notify maintainers
@ElvishJerricco

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 22.05 (Quokka), 22.05.4267.f42a45c015f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(novenary): `""`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202164
