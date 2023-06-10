From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dtc: fix overrides: use finalAttrs, not rec
Date: Sat, 10 Jun 2023 19:53:33 +0000
Message-ID: <237102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237102
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Prior to this commit, dtc was accessing its own derivation attributes via `rec`.  This means that
```
overrideAttrs (_: { doCheck = ..; })
```
will produce inconsistent behavior, with part of the derivation seeing the old value and part seeing the new value.

finalAttrs is the preferred way to do this.  Let's switch to that.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237102
base-commit: a12a82e90bcbff3f6fa72fc4e708d850da7e5e8b
