From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysql80: Can't compile due to 'TRUE' was not declared in this scope
Date: Sat, 13 Mar 2021 00:04:57 +0000
Message-ID: <116121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116121
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
mysql80 is failing to build

**To Reproduce**
1. checkout latest nixpkgs-unstable (c5147860e23ed75ce9d40298c66b416c00be1167 as of this issue)
2. nix-build -A mysql80

**Expected behavior**
mysql80 should build successfully

**Additional context**
Failure is the following:

```
[ 72%] Building CXX object sql/CMakeFiles/sql_main.dir/mysqld_thd_manager.cc.o
[ 72%] Building CXX object sql/CMakeFiles/sql_main.dir/mdl_context_backup.cc.o
[ 72%] Building CXX object sql/CMakeFiles/sql_main.dir/locking_service.cc.o
/build/mysql-8.0.22/sql/mysqld.cc: In function 'int mysqld_main(int, char**)':
/build/mysql-8.0.22/sql/mysqld.cc:6991:30: error: 'TRUE' was not declared in this scope
 6991 |     my_getopt_skip_unknown = TRUE;
      |                              ^~~~
[ 72%] Building CXX object sql/CMakeFiles/sql_main.dir/opt_costconstantcache.cc.o
[ 72%] Building CXX object sql/CMakeFiles/sql_main.dir/opt_costconstants.cc.o
```

**Notify maintainers**
@orivej @7c6f434c

**Metadata**
```
❯ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/mmj80vxbdyvxwfx3hvlynqmnw62rwqjc-nix-info
copying path '/nix/store/mmj80vxbdyvxwfx3hvlynqmnw62rwqjc-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.17-1rodete5-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(fmzakari): `"home-manager, nixpkgs-21.03pre254870.1121b2259b7"`
 - nixpkgs: `/home/fmzakari/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116121
