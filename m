From: "mkgvt" <mkgvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Permissions on /var/cache/locatedb prevent mlocate from being used except by root
Date: Thu, 01 Jul 2021 12:13:21 +0000
Message-ID: <128880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128880
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A non-root user cannot access the database for mlocate due to incorrect permissions.

**To Reproduce**
Steps to reproduce the behavior:
1. Set `services.locate.locate = pkgs.mlocate` and `nixos-rebuild switch`.
2. Attempting to find a file as a non-root user ends in an error.
```
$ locate subgid
/run/current-system/sw/bin/locate: can not open `/var/cache/locatedb': Permission denied
/run/current-system/sw/bin/locate: can not open `/var/cache/locatedb': Permission denied
```
3. The permissions for locatedb show why:
```
$ ls -l /var/cache/locatedb
47777 -rw-r----- 1 root mlocate 127221472 Jul  1 02:15 /var/cache/locatedb
```
4. Changing the permissions solves the problem:
```
$ sudo chmod o+r /var/cache/locatedb
$ ls -l /var/cache/locatedb
47777 -rw-r--r-- 1 root mlocate 127221472 Jul  1 02:15 /var/cache/locatedb
$ locate subgid
/etc/subgid
```
Related issues
* Obliquely mentioned in [#31485](https://github.com/NixOS/nixpkgs/issues/31485#issuecomment-343729661).
* [#124081](https://github.com/NixOS/nixpkgs/issues/124081) discusses using plocate which will also need to have correct permissions to operate.
* [#53925](https://github.com/NixOS/nixpkgs/issues/53925) discusses changing the default locate from findutils to mlocate as the former can expose private paths.

**Expected behavior**
A non-root user must be able to use mlocate or there is no reason for installing it.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.122, NixOS, 20.09.4379.6953332fb7b (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-20.09.4379.6953332fb7b"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/128880
