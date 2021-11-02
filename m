From: "ratorx" <ratorx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/syncoid: Permission delegation doesn't work fully with inherited mountpoints
Date: Tue, 02 Nov 2021 01:58:44 +0000
Message-ID: <144179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144179
X-GitHub-Login: ratorx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Syncoid permission delegation doesn't work fully in all cases. Specifically, the service fails when:
* a new dataset is created
* the created dataset inherits a mountpoint (and the mountpoint is not `legacy`)

It's not a serious breakage. The dataset and snapshots are created successfully and future runs succeed. However, the created dataset is not auto-mounted (as would be expected when it inherits the mountpoint). Also, the systemd service technically fails, although that's a minor point.

### Steps To Reproduce
* Create the parent destination dataset with a mountpoint (e.g. `zfs create -o mountpoint=/foo rpool/foo`)
* Try to sync a source dataset to `rpool/foo/bar`

### Expected behavior
Not sure what the right thing to do here. At the minimum add a note about this, so people can decide when to opt out of delegation?

A slightly hacky fix would be to suppress this specific error from syncoid (haven't looked into exactly what goes wrong, so I can't say if this can be done just with the exit code, or if the output needs to be parsed for the underlying zfs invocation error) and then add an `ExecStartPost` which runs `zfs mount -a` with full privilege.

Any other options? The underlying problem is [the inability to delegate mount privilege to users on Linux](https://github.com/openzfs/zfs/discussions/10648).

### Notify maintainers
@lopsided98

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.76, NixOS, 21.05.3964.6c0c3014634 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(reeto): `"home-manager, unstable-21.11pre324423.34ad3ffe08a"`
 - channels(root): `"nixos-21.05.3964.6c0c3014634, sops-nix"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: syncoid
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144179
