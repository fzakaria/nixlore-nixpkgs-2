From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-manager can't use zpool for storage(cant refresh volume list)
Date: Wed, 20 Apr 2022 02:34:54 +0000
Message-ID: <169387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169387
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
virt-manager can't use zpool for storage(cant refresh volume list)

### Steps To Reproduce
Steps to reproduce the behavior:
 `sudo zfs create -V 50G tank/<name>`

### Expected behavior
![2022-04-20_10-23](https://user-images.githubusercontent.com/96685074/164134932-c3b7cb46-5642-4a36-a021-68ebd97c45d0.png)
![2022-04-20_10-24](https://user-images.githubusercontent.com/96685074/164135042-ed0ceb94-dc16-4f44-949b-b78f068eb547.png)
```console
$ zfs list
NAME        USED  AVAIL     REFER  MOUNTPOINT
tank       57.4G   404G      192K  none
tank/home  1.74G   404G     1.74G  legacy
tank/<name>   51.6G   455G       88K  -
tank/nix   4.14G   404G     4.14G  legacy
$ ls /dev/zvol/tank/
lrwxrwxrwx 9 root 20 Apr 10:20 mac -> ../../zd0
```
### Notify maintainers

@globin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.3, NixOS, 22.05 (Quokka), 22.05.20220419.c10c891`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169387
