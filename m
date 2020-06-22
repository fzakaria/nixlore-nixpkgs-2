From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust Nightly is missing a library
Date: Mon, 22 Jun 2020 19:27:43 +0000
Message-ID: <91314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91314
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

As of rust nightly 2020-06-22, Rust nightly cannot find libz.so.1
This issue is not present in Rust nightly 2020-06-21.

**To Reproduce**
Steps to reproduce the behavior:
```
nix-shell -p rustup
rustup update nightly
rustup run nightly rustc
```
```
/home/jade/.rustup/toolchains/nightly-x86_64-unknown-linux-gnu/bin/rustc: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
```

**Expected behavior**
rustc works


**Additional context**
This also happens with rust nightly from https://github.com/mozilla/nixpkgs-mozilla


**Notify maintainers**
@Mic92

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.46, NixOS, 20.03.2262.2b417708c28 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2262.2b417708c28, nixpkgs-unstable-20.09pre221694.342eaba9ebb"`
 - channels(jade): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91314
