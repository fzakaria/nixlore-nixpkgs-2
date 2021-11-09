From: "ralfbiedert" <ralfbiedert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Podman oci-containers won't start on ZFS
Date: Tue, 09 Nov 2021 22:11:38 +0000
Message-ID: <145261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145261
X-GitHub-Login: ralfbiedert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have a working `virtualisation.oci-containers.containers...` setup with Docker on a ZFS file system. [Following the Wiki](https://nixos.wiki/wiki/Podman) and changing the backend to Podman all my services fail to start.

![image](https://user-images.githubusercontent.com/301288/141011188-ae6e1e6c-7fe2-4a48-80f5-e5a492d5dea2.png)

The root cause for these issues, following the `ExecStart` script and ultimately invoking `podman` as root manually, seems to be this error:

```
root > podman run gitea/gitea

Error: 'overlay' is not supported over zfs, a mount_program is required: backing file system is unsupported for this graph driver
```

Interestingly enough, running the same command as a regular user the container seems to be starting as expected:

```
some_user > podman run gitea/gitea

...
Server listening on :: port 22.
Server listening on 0.0.0.0 port 22.
```

My relevant ZFS mount points are:

```
ssd/root on / type zfs (rw,relatime,xattr,posixacl)
ssd/root/nix on /nix type zfs (rw,relatime,xattr,posixacl)
ssd/root/home on /home type zfs (rw,relatime,xattr,posixacl)
```

I could reproduce the error on `21.05`, as well as `unstable` (built today).

### Steps To Reproduce

1. Install a system with ZFS and mount points as described above.
2. Use the following config 
```
virtualisation = {
    oci-containers = {
      backend = "podman";
      containers = {
        gitea = {
          image = "gitea/gitea";
          user = "2000";
          ports = [ "127.0.0.1:3000:3000" ];
          environment = {
            LFS_START_SERVER = "true";
            USER_UID = "2000";
          };
          volumes = [ "/data/gitea:/data" ];
        };
     };
 };
};
```
3. Run `nixos-rebuild switch` to apply config
4. Run ` systemctl status podman-gitea.service` to check service status


### Expected behavior

A Podman container called `gitea` should be up and running as user `2000`.

### Notify maintainers

@marsam @adisbladis 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.77, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre328987.c935f5e0add"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145261
