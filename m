From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glusterfs: broken symlink `/var/lib/glusterd/hooks/1/delete/post/S57glusterfind-delete-post`
Date: Thu, 28 Sep 2023 17:10:37 +0000
Message-ID: <257863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257863
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I just installed glusterfs and notice a broken symlink:

```
# ls -l /var/lib/glusterd/hooks/1/delete/post/S57glusterfind-delete-post 
lrwxrwxrwx 1 root root 80 Jan  1  1970 /var/lib/glusterd/hooks/1/delete/post/S57glusterfind-delete-post -> ../../../../../../../libexec/glusterfs/glusterfind/S57glusterfind-delete-post.py
```

The target script is in the nix store:

```
# find /nix/store -name S57glusterfind-delete-post
/nix/store/n0jpzzwx55yp96fj14bs2lq1cckj827x-glusterfs-11.0/var/lib/glusterd/hooks/1/delete/post/S57glusterfind-delete-post
```

I don't know if this matters, but that `S57glusterfind-delete-post` is the only symlink in `/var/lib/glusterd`: all the other files and scripts are regular files.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `config.services.glusterfs.enable = true`
2. `nixos-rebuild switch` (you don't need to actually configure gluster)
3. `cat /var/lib/glusterd/hooks/1/delete/post/S57glusterfind-delete-post`

### Notify maintainers

@7c6f434c 

### Metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.4, NixOS, 23.11 (Tapir), 23.11.20230922.e35dcc0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257863
