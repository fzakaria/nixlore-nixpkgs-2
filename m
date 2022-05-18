From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: baresip: module_path in config set upon first invocation to current derivation and never updated
Date: Wed, 18 May 2022 15:37:19 +0000
Message-ID: <173505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173505
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In its configuration file baresip has a variable `module_path` that points to the directory holding its modules in the form of shared libraries. This variable is set upon the first invocation of the programme to the location of the current derivation. However, it remains set as updates occur and at some point if the old derivation is removed – or the format of the shared libraries were to deviate – the programme crashes.

Thank you to clever over on IRC (#nixos@libera.chat) for the debugging help.

### Steps To Reproduce

1. Install baresip with Nix.
2. Launch baresip: Configuration file is written, pointing `module_path` to the current derivation.
3. Wait until a new derivation appears and your current one is garbage collected.
4. Watch baresip go down in flames as it can no longer find its modules as `module_path` now points to a non-existent path.

### Expected behavior

Probably no reliance on `module_path` for Nix as it is incompatible with our packaging. Patch?

### Notify maintainers

@elohmeier and @7c6f434c.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.115, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337526.8b3398bc758, home-manager-21.11, nixos-unstable-22.05pre378063.1d7db1b9e4c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173505
