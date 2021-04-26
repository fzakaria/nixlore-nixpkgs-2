From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeWrapper doesn't cross-compile to windows
Date: Mon, 26 Apr 2021 11:40:42 +0000
Message-ID: <120726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120726
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
makeWrapper depends on bash, which doesn't build for windows (see #119206)
It makes sense that bash doesn't build for windows, since it's not supported, and it makes sense that makeWrapper depends on bash, since that's how the wrapper is run.

The problem is many packages depend on makeWrapper, including many libraries which also happen to build executables. What should be done about this? Should we build something into makeWrapper that just no-ops when cross-compiling to windows? Is there a way to get that same functionality working on windows?

see also https://github.com/NixOS/nixpkgs/pull/120076, where i fixed a specific instance of this

**To Reproduce**
Steps to reproduce the behavior:
1. build something that uses makeWrapper for windows (e.g. `nix-build '<nixpkgs>' --arg crossSystem '{ config = "x86_64-w64-mingw32"; libc = "msvcrt"; }' -A smpeg2`
2. it tries to build "hook", which tries to build bash and fails

**Expected behavior**
The package would build at least the library. Not sure if the executables are just not workable or if there's some way to get them working on windows.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.27, NixOS, 21.05pre281538.9e377a6ce42 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `"nixos-21.05pre281538.9e377a6ce42, nixos-hardware"`
 - channels(qolen): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: makeWrapper
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120726
