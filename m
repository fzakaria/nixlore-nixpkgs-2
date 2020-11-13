From: "Omoroca13" <Omoroca13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: umount fails for davfs
Date: Fri, 13 Nov 2020 10:44:38 +0000
Message-ID: <103683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103683
X-GitHub-Login: Omoroca13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A mounted davfs share cant be unmounted with umount or umount -t davfs

example:
umount /mnt/nextcloud
sh: umount: command not found

but umount.davfs works.

example:
umount.davfs /mnt/nextcloud
umount.davfs: waiting for mount.davfs (pid 24057) to terminate gracefully .. OK

This leads to systemd automount units not being able to umount automatically.
log:
Nov 13 11:35:02 NixOS-home systemd[1]: Unmounting /mnt/nextcloud...
Nov 13 11:35:02 NixOS-home umount[397]: sh: umount: command not found
Nov 13 11:35:02 NixOS-home systemd[1]: mnt-nextcloud.mount: Mount process exited, code=exited, status=1/FAILURE
Nov 13 11:35:02 NixOS-home systemd[1]: Failed unmounting /mnt/nextcloud.
Nov 13 11:35:02 NixOS-home systemd[1]: Failed to expire automount, ignoring: No such device

**To Reproduce**
Steps to reproduce the behavior:
1. mount davfs share
2. try too umount
3. sh: umount command not found
4. share still mounted

**Expected behavior**
umount should be able to unmount davfs share

**Additional context**
The same is not true for mount.
Here both mount and mount.davfs work.

**Notify maintainers**
Cant see a Maintainer so notify some people that touched it :D
@Ma27 @flokli 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.76, NixOS, 20.09.1721.896270d629e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(brst): `""`
 - channels(root): `"nixos-20.09.1721.896270d629e, unstable-21.03pre251971.a371c107116"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103683
