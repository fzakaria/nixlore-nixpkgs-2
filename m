From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] lib/modules: Short-circuit unmatchedDefns when configs is empty
Date: Sun, 31 Oct 2021 18:16:00 +0000
Message-ID: <144022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144022
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Improve performance.

By short-circuiting, we don't have to evaluate as much of the
`options` trees.

Allocation stats show -0.55% percent in heap size.
`bench` shows

Before:
```
benchmarking nix-instantiate -A nixosTests.specialisation -A nixosTests.installer -A nixosTests.nginx -A nixosTests.postgresql
time                 122.2 s    (118.7 s .. 124.9 s, ci 0.990)
                     1.000 R²   (1.000 R² .. 1.000 R², ci 0.990)
mean                 120.8 s    (119.2 s .. 121.8 s, ci 0.990)
std dev              1.170 s    (310.6 ms .. 1.601 s, ci 0.990)
variance introduced by outliers: 19% (moderately inflated)
```
After:
```
time                 121.9 s    (116.2 s .. 128.3 s, ci 0.990)
                     1.000 R²   (NaN R² .. 1.000 R², ci 0.990)
mean                 120.2 s    (118.7 s .. 121.4 s, ci 0.990)
std dev              1.340 s    (313.6 ms .. 1.656 s, ci 0.990)
variance introduced by outliers: 19% (moderately inflated)
```
suggesting a 1.6% performance improvement, although that number is still bogus, considering the possible range of each combined measurement. Maybe I should have picked a lower confidence interval. I was hoping it would produce more samples for a high ci. I might still try that.

Performance report for d6ebd53 https://github.com/NixOS/nixpkgs/pull/144022/checks?check_run_id=4062089224

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144022
base-commit: c4eb2858ba4f318c058c789749fc0ccc4b66abdf
