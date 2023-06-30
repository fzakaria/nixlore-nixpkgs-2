From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.uvloop: does not build under qemu for aarch64
Date: Fri, 30 Jun 2023 09:33:11 +0000
Message-ID: <240691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240691
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I'm on an x86 system and use qemu to rebuild the aarch64 package, the `tests/test_regr1.py` test fails

### Steps To Reproduce
```
$ nix-build '<nixpkgs>' --argstr system aarch64-linux -A python3Packages.uvloop --check
(...)
tests/test_process_spawning.py .
tests/test_regr1.py F
tests/test_signals.py s.....................
```
### Expected behavior
Build successfully ;)

### Additional context

Might be related to the same problem that causes #240574

### Notify maintainers

/cc @costrouc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240691
