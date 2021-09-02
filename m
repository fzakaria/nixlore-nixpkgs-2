From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to ensure container volume is mounted
Date: Thu, 02 Sep 2021 01:47:27 +0000
Message-ID: <136432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136432
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I don't see a way to ensure containers defined in `virtualisation.oci-containers.containers` have their volumes mounted at service start. I have containers which mount directories under non-OS ZFS zpools and I'm concerned about the race condition on system startup/shutdown.

The `virtualisation.oci-containers.containers.<name>.volumes` option is provided, but doesn't appear to do more than add the mount to the `docker run` (or equivalent) command.

I can see two potential solutions here. One is that `virtualisation.oci-containers.containers.<name>.volumes` is processed and elements are added to `RequiresMountsFor` [1] in the systemd service unit config. I *think* this works as desired if the mount point is `/tank` and `RequiresMountsFor=/tank/foo/bar` is specified.

Second, the `serviceConfig` could be exposed and clients add `RequiresMountsFor` manually. I consider myself a NixOS novice so this may be possible and I just don't know how. It's not in the searchable option list. I am sometimes confused why these powerful options are not more frequently exposed.

I may be able to implement either of these solutions but would appreciate confirmation that either of these is OK.

Thanks for NixOS!

[1] https://www.freedesktop.org/software/systemd/man/systemd.unit.html#RequiresMountsFor=

### Notify maintainers
@Philipp-M

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.45, NixOS, 21.05.1353.c06613c25df (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"home-manager-21.05, nixos-21.05.1353.c06613c25df"`
 - channels(craig): `""`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/136432
