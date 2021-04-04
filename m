From: "lycheese" <lycheese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackages.ssh fails to build in nixos-unstable
Date: Sun, 04 Apr 2021 13:39:40 +0000
Message-ID: <118462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118462
X-GitHub-Login: lycheese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Installing r-ssh fails during configure phase

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell --pure -p rPackages.ssh`
  nix log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/3q5xmf1hfvh45444lhklfhxnhgnivsah-ssh_0.7.0.tar.gz
source root is ssh
setting SOURCE_DATE_EPOCH to timestamp 1595323802 of file ssh/MD5
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
@nix { "action": "setPhase", "phase": "installPhase" }
installing
* installing *source* package 'ssh' ...
** package 'ssh' successfully unpacked and MD5 sums checked
** using staged installation
sh: ./configure: not found
Warning in system(cmd) : error in running command
ERROR: configuration failed for package 'ssh'
* removing '/nix/store/24wwj7dvlyphd516vj1rfwdlrrqvv07m-r-ssh-0.7.0/library/ssh'
```
**Expected behavior**
Package gets built and installed

**Additional context**
Running:
``` sh
nix-shell -A rPackages.ssh
unpackPhase
cd ssh
configurePhase
```
results in the following:
  stdout
```
configure flags: --prefix=/nix/store/24wwj7dvlyphd516vj1rfwdlrrqvv07m-r-ssh-0.7.0
Using PKG_CFLAGS=
Using PKG_LIBS=-lssh
./configure: line 49: /bin/R: No such file or directory
./configure: line 50: /bin/R: No such file or directory
./configure: line 51: /bin/R: No such file or directory
---------------------------- [ANTICONF] --------------------------------
Configuration failed because libssh was not found. Try installing:
 * deb: libssh-dev (Debian, Ubuntu, etc)
 * rpm: libssh-devel (Fedora, EPEL)
 * brew: libssh (OSX)
If libssh is already installed, check that 'pkg-config' is in your
PATH and PKG_CONFIG_PATH contains a libssh.pc file. If pkg-config
is unavailable you can set INCLUDE_DIR and LIB_DIR manually via:
R CMD INSTALL --configure-vars='INCLUDE_DIR=... LIB_DIR=...'
-------------------------- [ERROR MESSAGE] ------------------------------
./configure: line 54: -E: command not found
-------------------------------------------------------------------------
```
**Notify maintainers**
@prusnak seems to be the last person to have touched the builder.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.108, NixOS, 21.05.20210330.04a2b26 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - nixpkgs: `/nix/store/fcznmw8i5jhbxc71jqfglw9zyjrbxy4r-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- rPackages.ssh
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118462
