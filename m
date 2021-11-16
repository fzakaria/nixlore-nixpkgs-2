From: "tavi-vi" <tavi-vi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Service ordering issue, NFS services start before sssd
Date: Tue, 16 Nov 2021 16:29:21 +0000
Message-ID: <146265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146265
X-GitHub-Login: tavi-vi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using both NFS and sssd, the service for sssd starts after NFS services that may depend on it, which causes rpc.gssd and rpc.idmap to not use sssd.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure sssd for authentication and nss user/group resolving
2. Configure NFS share to use kerberos
3. Reboot
4. Connect to NFS share from client
5. List files in share (will show they're owned by nobody:nogroup) or try to create files, with authorized user (will fail, permission denied)

### Expected behavior
sssd should either be configured to start before NFS, or NFS should recognize when it starts

### Additional context
I added `systemd.services.sssd.before = [ "nfs-idmapd.service" "rpc-gssd.service" "rpc-svcgssd.service" ];` to my config, and it seems to have fixed the issue. I'm sure there's a more correct solution since, for instance, CentOS doesn't do anything like that, though I can't tell what they are doing to not cause this issue.

### Notify maintainers
@bbigras
@abbradar
@e-user

### Metadata
```console
[root@fileserver:/home/tavi]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.74, NixOS, 21.05.3892.70904d4a992 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nfs-utils sssd
# a list of nixos modules affected by the problem
module: services.nfs.server services.sssd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146265
