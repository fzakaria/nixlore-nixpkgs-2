From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] express #208478 as assertions
Date: Tue, 10 Jan 2023 11:05:36 +0000
Message-ID: <210019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210019
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

PR #208478 added a lot of documentation about which packages were    rebuilt in each stage of the stdenv bootstrap.  However nothing    checks that these comments agree with reality; they can bitrot over    time.  This PR rewrites those comments as assertions, so they cannot    bitrot.

This conversion did expose some ambiguity in our scheme for naming the stages.   Suppose that `pkgs.stdenv.name=="stdenv-stage4"`.  Which of these is "the stage4 coreutils"?

```
pkgs.coreutils
pkgs.stdenv.__bootPackages.coreutils
```

The choice is arbitrary, and both choices have confusing corner cases.  We should revisit this at some point.


###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] powerpc64le-linux
  - [x] aarch64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210019
base-commit: 2d285b1590ee2326d234a31cdc4a632ab3d2443d
