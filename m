From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Openldap clients ignore system-wide LDAP client configuraiton in /etc/ldap.conf
Date: Mon, 18 Jul 2022 11:03:00 +0000
Message-ID: <181937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181937
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The system-wide LDAP client configuration in `/etc/ldap.conf` is ignored by Openldap client programs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Put settings into `/etc/ldap.conf` via `config.settings.ldap.*`
2. Run `ldapsearch` or any other Openldap client

### Expected behavior
Openldap client programs should obey the system-wide configuration file in `/etc/ldap.conf`.

### Additional context
strace shows it's reading the example configuration from the package instead:

```
$ strace -e file ldapsearch
[...]
openat(AT_FDCWD, "/nix/store/j8mm1wgsx4vmxaxbf6ximq59ry5qj7yl-openldap-2.6.2/etc/ldap.conf", O_RDONLY) = 3
newfstatat(3, "", {st_mode=S_IFREG|0444, st_size=247, ...}, AT_EMPTY_PATH) = 0
openat(AT_FDCWD, "/home/dan/ldaprc", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/dan/.ldaprc", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "ldaprc", O_RDONLY)    = -1 ENOENT (No such file or directory)
[...]
```

Since commit 39ef6322b5b9dcddaee2a1caf7b07c09747784a2 the openldap package no longer passes `--sysconfdir=/etc` to configure, it only passes `sysconfdir=${placeholder "out"}/etc` to make instead.

### Notify maintainers
@ajs124 @das_j @hexa

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05.git.c88aa8fd317M`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `""`
 - nixpkgs: `/home/dan/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181937
