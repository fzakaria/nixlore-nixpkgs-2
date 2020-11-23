From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graphviz: dot2gxl.1.gz symlink target is not consistent
Date: Mon, 23 Nov 2020 21:45:51 +0000
Message-ID: <104708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104708
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When building `graphviz` multiple times, `man/man1/dot2gxl.1.gz` may point to either `gv2gxl.1.gz` or `gxl2gv.1.gz`.

This is not a very important distinction, because `gv2gxl.1.gz` in turn symlinks to `gxl2gv.1.gz`. However, it would be nice to be consistent about that because it makes auditing a nixpkgs cache for unexpected data harder (see 'reproducible builds').

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build <nixpkgs> -A graphviz --check`

**Expected behavior**

This should produce the same output as hydra every time, but doesn't.

**Additional context**

The non-gzipped manpages are replaced by symlinks in the `install-data-hook` target of `cmd/tools/Makefile`.

I guess this could be some race condition between the process that runs the `install-data-hook` and the process that replaced the manpages with their gzipped counterparts. However, it is unclear to me how/where the latter happens.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104708
