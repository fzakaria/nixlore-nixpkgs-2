From: "monokrome" <monokrome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: transmission: package should not set permissions
Date: Wed, 24 Nov 2021 08:41:28 +0000
Message-ID: <147239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147239
X-GitHub-Login: monokrome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If a network share is being used for Transmission, all `nixos-rebuild` operations fail because transmission will try to set permissions but network shares (and likely other filesystems) may or may not allow such actions.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Set up a network share without chmod permissions, for instance NFS on a Synology NAS (which doesn't allow the chmod)
2. Add transmission, using the aforementioned mount for it's file
3. Run `nixos-rebuild switch --upgrade`
4. Watch `nixos-rebuild` fail due to this issue

### Expected behavior

Transmission expects the sysadmin to set up their permissons with custom paths, or - if that is not ideal - provides an option to prevent permission setting.

### Screenshots

https://user-images.githubusercontent.com/242997/143203464-0f4bda78-f056-4f4d-a646-a4d322ee04a2.png

### Notify maintainers

@ju1m

### Metadata
```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/1bpw671p7r93sp3sbdxq9ly6h4npx5ff-bash-interactive-4.4-p23-dev
copying path '/nix/store/1bpw671p7r93sp3sbdxq9ly6h4npx5ff-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.79, NixOS, 21.05.4349.09650059d7f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.4349.09650059d7f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
attribute:
  - "download-dir"
  - "incomplete-dir"
  - "watch-dir"

module: transmission
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147239
