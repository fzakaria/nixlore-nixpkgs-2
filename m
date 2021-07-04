From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mariadb has gcc in runtime closure
Date: Sun, 04 Jul 2021 11:24:59 +0000
Message-ID: <129236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129236
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone! This is maybe a bug, but more of a plea for help from someone with knowledge of **GCC libs** and the **pam_*** stuff.

**Describe the bug**

GCC is present in the runtime closure of mariadb, which makes it >200MiB larger.

**Additional context**

Files containing GCC's hash:
- `${mariadb}/share/pam/lib/security/pam_mariadb_mtr.so`
- `${mariadb}/share/pam/lib/security/pam_user_map.so`

Those files, in turn, refer to the paths:
- `${gcc}/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/crtbeginS.o`
- `${gcc}/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/crtendS.o`


I don't know what these object files or the pam libs are, so I'm asking here for help with identifying and removing them.

One reason why it would be nice to remove GCC from the closure is for building container images. Currently an image built with `dockerTools.buildImage` containing only `mariadb` has ~850MB which is twice the size of `docker.io/library/mariadb`. 

**Notify maintainers**
@thoughtpolice 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.45, NixOS, 21.05.1268.21b696caf39 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(kpg): `""`
 - channels(root): `"nixos-21.05.1268.21b696caf39"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: mariadb
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129236
