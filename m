From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect assertion for vault storagePath
Date: Thu, 03 Jun 2021 22:43:34 +0000
Message-ID: <125581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125581
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When configuring the Vault module if one selects `raft` as storage backend and sets `storagePath`, they get the following error message:

```text
You must set services.vault.storagePath only when using the "file" backend
```
This is not correct as the integrated storage backed (raft) also persists to disk. See https://www.vaultproject.io/docs/configuration/storage/raft.

**To Reproduce**

1. Enable vault (`services.vault.enable = true;`)
2. Set `services.vault.storageBackend = "raft";`
3. Set `services.vault.storagePath = "/var/db/vault";`

**Expected behavior**

The configuration should be evaluated without any errors.

**Notify maintainers**

@Volth

**Metadata**

```text
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05.650.eaba7870ffc (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"nixos-21.05.650.eaba7870ffc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:

```yaml
module: nixos/modules/services/security/vault.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125581
