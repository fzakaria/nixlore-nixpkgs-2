From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xandikos: disable failing tests
Date: Thu, 23 Sep 2021 14:25:03 +0000
Message-ID: <139173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139173
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

without this fix, the build errors:
```
======================================================================
ERROR: test_iter_with_etag (xandikos.tests.test_store.TreeGitStoreTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/xandikos/tests/test_store.py", line 354, in test_iter_with_etag
    bid = self.add_blob(gc, "foo.ics", EXAMPLE_VCALENDAR1)
  File "/build/source/xandikos/tests/test_store.py", line 473, in add_blob
    gc.repo.stage(name.encode("utf-8"))
  File "/nix/store/vgy5hz61k5fszhq1fx4n7ph5yi64jrck-python3.9-dulwich-0.20.25/lib/python3.9/site-packages/dulwich/repo.py", line 1279, in stage
    fs_path = os.fsencode(fs_path)
  File "/nix/store/dqxic3j7csd4ywn94n4smmnz55p039g3-python3-3.9.6/lib/python3.9/os.py", line 810, in fsencode
    filename = fspath(filename)  # Does type-checking of `filename`.
TypeError: expected str, bytes or os.PathLike object, not int

======================================================================
ERROR: test_iter_with_etag_missing_uid (xandikos.tests.test_store.TreeGitStoreTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/xandikos/tests/test_store.py", line 347, in test_iter_with_etag_missing_uid
    bid = self.add_blob(gc, "foo.ics", EXAMPLE_VCALENDAR_NO_UID)
  File "/build/source/xandikos/tests/test_store.py", line 473, in add_blob
    gc.repo.stage(name.encode("utf-8"))
  File "/nix/store/vgy5hz61k5fszhq1fx4n7ph5yi64jrck-python3.9-dulwich-0.20.25/lib/python3.9/site-packages/dulwich/repo.py", line 1279, in stage
    fs_path = os.fsencode(fs_path)
  File "/nix/store/dqxic3j7csd4ywn94n4smmnz55p039g3-python3-3.9.6/lib/python3.9/os.py", line 810, in fsencode
    filename = fspath(filename)  # Does type-checking of `filename`.
TypeError: expected str, bytes or os.PathLike object, not int

----------------------------------------------------------------------
Ran 137 tests in 1.008s

FAILED (errors=2)
Test failed: <unittest.runner.TextTestResult run=137 errors=2 failures=0>
```
###### Things done

I'm running this on my server and it is working

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139173
base-commit: 1f2b8b7b634dc704cdb6eefde9f44ea9425525f0
