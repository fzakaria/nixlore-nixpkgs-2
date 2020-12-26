From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libuv fails to build on certain systems
Date: Sat, 26 Dec 2020 19:36:49 +0000
Message-ID: <107657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107657
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I happened to have rebuilt `libuv` on my machine while testing a PR (https://github.com/NixOS/nixpkgs/pull/98915#issuecomment-751387547), and it failed. I thought it was due to that PR (cause on nixpkgs master it wasfetched it from the binary cache). I built master again with `nix-build --check libuv`, and was able to also get the build to fail there.

I suspected this to be somewhat CPU related. My workstation has a AMD Ryzen 9 3900X. On another machine (Intel Xeon CPUs) I seem to be able to build it.

**To Reproduce**
Steps to reproduce the behavior:
1.  `nix-build --check libuv` on current master
```
not ok 72 - fs_fstat
# exit code 134
# Output from process `fs_fstat`:
# Assertion failed in test/test-fs.c on line 1389: s->st_dev == (uint64_t) t.st_dev
```

**Expected behavior**
I'd expect it to build.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107657
