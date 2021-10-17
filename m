From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTest closure too big for headless tests
Date: Sun, 17 Oct 2021 22:52:58 +0000
Message-ID: <142036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142036
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

NixOS tests include graphical bells and whistles by default.
When the vm testing infrastructure is used out-of-tree, this causes more "build" dependencies to be downloaded than necessary.
This pain is mostly felt in external projects, but will also speed up non-graphical tests within NixOS.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Invoke `nixosTest` in an external project which uses its own commit of nixpkgs
2. Observe that a bunch of graphical libs and tools are downloaded

### Expected behavior

NixOS tests are non-graphical by default. Only graphical use results in download of graphical dependencies.

### Notify maintainers

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - nixosTest
 - nixosTests
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142036
