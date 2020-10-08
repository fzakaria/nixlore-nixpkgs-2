From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: default graalvm8 build can't find sys/sdt.h
Date: Thu, 08 Oct 2020 09:37:10 +0000
Message-ID: <100021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100021
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The build breaks with

>/tmp/nix-build-jvmci-19.3-b05.drv-0/source/src/share/vm/utilities/dtrace.hpp:31:10: fatal error: sys/sdt.h: No such file or directory

**To Reproduce**
Steps to reproduce the behavior:
```
nix-shell -E 'with import <nixpkgs> { }; runCommand "getgraal" { buildInputs = [ graalvm8 ]; } ""'
```
**Expected behavior**
A shell with env as specified.

**Notify maintainers**

@volth

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

>warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixpkgs' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/q2bh089frm32ys4gx104gc2c3p96b647-nix-info
copying path '/nix/store/q2bh089frm32ys4gx104gc2c3p96b647-nix-info' from 'https://cache.nixos.org'...
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixpkgs' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
> - system: `"x86_64-linux"`
> - host os: `Linux 4.4.0-18362-Microsoft, Arch Linux, noversion`
> - multi-user?: `no`
> - sandbox: `no`
> - version: `nix-env (Nix) 2.3.7`
> - channels(573): `"nixpkgs-21.03pre243353.6d4b93323e7"`
>warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixpkgs' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
> - nixpkgs: `/home/573/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100021
