From: "ddz" <ddz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `boot.initrd.secrets` cannot specify destination paths in `/run`
Date: Sun, 01 Aug 2021 16:24:30 +0000
Message-ID: <132330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132330
X-GitHub-Login: ddz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`boot.initrd.secrets` cannot specify destination paths in `/run`  because they are copied into place in the initrd before special mounts like `/run` are mounted. If the destination path of any secrets are within `/run`, `/run` will be mounted over those secrets in the initrd.

This complicates creating a setup where a `ramfs` like `/run/keys` is always used to more securely store secrets, even after the initrd terminates. Ideally, the secrets would be available as needed to mount filesystems (LUKS, ZFS, etc) both during stage-1 and stage-2 boot as well as during multi-user to permit mounting encrypted ZFS non-root filesystems, rebuilding NixOS configuration, and filesystem maintenance. As long as these secrets files are only readable by root, this does not weaken security because the secrets are already available to the root user by reading the initrd-secrets image from /boot/kernels (for example).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create encrypted root LUKS or ZFS filesystem with a keyfile in `/run/keys/rootfs`
2. Configure `boot.initrd.secrets` with an attribute name of `/run/keys/rootfs` (destination path within initrd)
3. Reboot and root filesystem will fail to mount

### Expected behavior
It is expected that secrets at paths within `/run/keys` configured in `boot.initrd.secrets` can be used by the initrd to mount the root filesystem.

### Additional context
While this can be worked around with `initrd.preDeviceCommands` and `keyFile` arguments to LUKS filesystems, it is the most complicated for encrypted ZFS filesystems that specify their keylocation as a file path. Using `/run/keys` as a stable namespace for keys during stage-1, stage-2, and multi-user greatly simplifies configuration and managing secrets without weakening security (because root can already read the secrets from the initrd-secrets image).

I create a PR #129449 which I believe corrects this issue.

### Notify maintainers

As best I can tell from git history: @emilazy @shlevy

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.05.1523.b2f87e0043a (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(user): `"home-manager-20.09"`
 - channels(root): `"nixos-21.05.1523.b2f87e0043a, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: boot.initrd.secrets
# a list of nixos modules affected by the problem
module: nixos/stage-1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132330
