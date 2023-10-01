From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rclone should provide a symlink name `mount.rclone`
Date: Sun, 01 Oct 2023 21:06:24 +0000
Message-ID: <258478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258478
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be able to use `rclone` as a regular file system from `mount`, `fstab`, or `systemd`, it needs to provide a symbolic link.

a symlink called `mount.rclone` will make this command work:
```sh
mount -t rclone gdrive: test
```and symlink called `rclonefs` will make this command work:
```sh
mount -t fuse.rclonefs gdrive: test
```
but it's not possible to use this command:
```sh
mount -t fuse.rclone gdrive: test
```
because `rclone` only acts as a file system helper when called (argv[0]) as `rclonefs` or `mount.rclone`.

more doc:
 - https://rclone.org/commands/rclone_mount/#rclone-as-unix-mount-helper
 - man mount (look for `mount.<type>` and file system helpers)
 - sshfs in nixos: https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/tools/filesystems/sshfs-fuse/common.nix#L35C48-L35C48

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258478
