From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: exiv2: build failure on aarch64-darwin since 2021
Date: Sun, 31 Jul 2022 16:43:33 +0000
Message-ID: <184265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184265
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build nixpkgs#exiv2`

### Build log

```
======================================================================
FAIL: test_run (bugfixes.redmine.test_issue_683.PercentABrokenInRename)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-exiv2-0.27.5.drv-0/source/tests/bugfixes/redmine/test_issue_683.py", line 26, in tearDown
    self.assertTrue(os.path.exists(self.new_file))
AssertionError: False is not true

----------------------------------------------------------------------
Ran 266 tests in 22.655s
```

See [Hydra](https://hydra.nixos.org/job/nixpkgs/staging-next/exiv2.aarch64-darwin/all?page=6).

### Additional context

- Adding `rm -f ../tests/bugfixes/redmine/test_issue_683.py` in `preCheck` fixes the build on my machine.
- Broken since #127172.

### Notify maintainers

@paperdigits

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184265
