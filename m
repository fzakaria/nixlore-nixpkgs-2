From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autoconf: missing runtime dependency on /bin/sed, /bin/expr, basename,...
Date: Sat, 11 Sep 2021 08:08:11 +0000
Message-ID: <137360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137360
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
autoconf is a shell script that uses `/bin/sh` interpreter and some utilities like `sed` inside, both of which are breaking out of nixpkgs to `/bin/sed` or other default locations.
Note: it could be tricky to resolve if there are circular bootstrap dependencies.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix why-depends nixpkgs.autoconf nixpkgs.gnused`
```console
'nixpkgs.autoconf' does not depend on 'nixpkgs.gnused'
```
2. `grep "\<sed\>" $(nix-build '<nixpkgs>' -A autoconf)/bin/autoconf`
```console
    sed '/^.*\/\([^/][^/]*\)\/*$/{
	 *\'*) arg=`$as_echo "$1" | sed "s/'/'\\\\\\\\''/g"` ;; #'
	 *\'*) arg=`$as_echo "$2" | sed "s/'/'\\\\\\\\''/g"` ;; #'
       traces="$traces --trace='"`$as_echo "$optarg" | sed "s/'/'\\\\\\\\''/g"`"'"
       traces="$traces --trace='"`$as_echo "$2" | sed "s/'/'\\\\\\\\''/g"`"'"
```
3. `head -n 1 `nix-build '<nixpkgs>' -A autoconf`/bin/autoconf`
```console
#! /bin/sh
```
4. `strace -f $(nix-build '<nixpkgs>' -A autoconf)/bin/autoconf -W "'foobar'" 2>&1 | grep exec`
```console
execve("/nix/store/f85bcv4kdmknxwpi175vnfmrr0f4xvgs-autoconf-2.69/bin/autoconf", ["/nix/store/f85bcv4kdmknxwpi175vn"..., "-W", "'foobar'"], 0x7ffe683d9da8 /* 58 vars */) = 0
[pid 29411] write(1, "noexec         \toff\n", 20 <unfinished ...>
[pid 29409] <... read resumed>"noexec         \toff\n", 512) = 20
[pid 29424] execve("/usr/bin/expr", ["expr", "a", ":", "\\(a\\)"], 0x55bcd4c67a20 /* 61 vars */) = 0
[pid 29425] execve("/usr/bin/expr", ["expr", "00001", ":", ".*\\(...\\)"], 0x55bcd4c67a20 /* 61 vars */) = 0
[pid 29426] execve("/usr/bin/basename", ["basename", "--", "/"], 0x55bcd4c67a20 /* 61 vars */) = 0
[pid 29428] execve("/usr/bin/basename", ["basename", "--", "/"], 0x55bcd4c67a20 /* 61 vars */) = 0
[pid 29430] execve("/usr/bin/basename", ["basename", "--", "/nix/store/f85bcv4kdmknxwpi175vn"...], 0x55bcd4c67a20 /* 61 vars */) = 0
[pid 29431] execve("/usr/bin/expr", ["expr", "x-W", ":", "x\\(--[^=]*\\)", "|", "x-W", ":", "x\\(-.\\)"], 0x55bcd4c704a0 /* 61 vars */) = 0
[pid 29432] execve("/usr/bin/expr", ["expr", "x-W", ":", "x--[^=]*=\\(.*\\)", "|", "x-W", ":", "x-.\\(.*\\)"], 0x55bcd4c704a0 /* 61 vars */) = 0
[pid 29435] execve("/bin/sed", ["sed", "s/'/'\\\\''/g"], 0x55bcd4c704a0 /* 61 vars */) = 0

```
### Expected behavior
Runtime dependencies of autoconf should be captured in nixpkgs, it should be using nixpkgs utilities (ideally applies to both `sh` and `sed`). Some tricks may be required to make nixpkgs bootstrapping work.

### Notify maintainers
@andir

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.80-gentoo-r1, Gentoo, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(divanorama): `"nixgl, nixpkgs-21.11pre312229.08ef0f28e3a, stable2009-20.09.4393.068984c00e0, stable2105-21.05.2873.6bfe71f2a4e, nixos-18.03-18.03.133402.cb0e20d6db9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- autoconf
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137360
