From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncoid: unable to destroy snapshots
Date: Thu, 16 Feb 2023 08:55:05 +0000
Message-ID: <216614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216614
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Syncoid services created by the Syncoid NixOS module fail to destroy their snapshots when done, leaving behind many snapshots that must be manually cleaned up.

### Steps To Reproduce
Steps to reproduce the behavior:
1. On a NixOS system installed on a ZFS root, and
2. All datasets declared in `fileSystems.<name>` with the attributes
   1. `fsType = zfs` and
   2. `options = ["zfsutil"]`
3. Configure `syncoid` NixOS module like
```nix
  services.syncoid = {
    enable = true;
    sshKey = /var/lib/syncoid/id_rsyncnet_auto;
    commonArgs = [
      "--recursive"
    ];
    commands = {
      "rpool/userdata" = {
        target = "root@example.net:backup/nixos";
        sendOptions = "wc";
      };
    };
  };
```
4. Trigger the service early by running `sudo systemctl start syncoid-rpool-userdata.service`

The sync will complete successfully, but cleanup of the syncoid snapshots fails with the error
```console
cannot destroy snapshots: permission denied
```
### Expected behavior
For the `syncoid` snapshots to be destroyed after syncing.

### Additional context
In my setup, the dataset being synced contains children, and I am unsure whether the bug occurs when not using the `--recursive` option to Syncoid.

### Notify maintainers
@lopsided98

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.9, NixOS, 22.11 (Raccoon), 22.11.20230204.8e82401`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(aidan): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216614
