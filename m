From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncurses-5's symlink approach to providing libtinfo.so is broken
Date: Sun, 07 Jun 2020 20:30:19 +0000
Message-ID: <89769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89769
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When instantiated with `abiVersion="5"` the `ncurses` derivation creates a symlink from `libtinfo.so` to `libncursesw.so`. This is not a robust way to produce an ABI compatibility wrapper since the `soname`  will be `ncurses` rather than `tinfo` as expected. This results in issues like #85924, where the dynamic linker notices the inconsistency and fails.

**To Reproduce**

See #85924 for one manifestation of this issue.

**Expected behavior**
`libtinfo.so` can be loaded without any trouble.

**Notify maintainers**

@OmnipotentEntity @Mic92 @matthewbauer @Ericson2314 @andrew-d 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89769
