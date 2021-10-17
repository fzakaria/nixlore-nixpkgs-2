From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_flatpak:_1.10.2_=E2=86=92_1.12.2?=
Date: Sun, 17 Oct 2021 01:46:40 +0000
Message-ID: <141913.c945033961@nixpkgs.nixlore.dev>
In-Reply-To: <141913@nixpkgs.nixlore.dev>
References: <141913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141913#issuecomment-945033961
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I let `nix-build nixos/tests/installed-tests -A flatpak` run on my machine for quite a while, eventually it ended with this, not sure if it's related:
```
================ test-repo.sh:989 - flatpakrepo ================                                                                                                                                    [0/1824]
OK closing connection
PASS: flatpak/test-repo@system.wrap.test
SUMMARY: total=46; passed=35; skipped=0; failed=11; user=1333.5s; system=1042.8s; maxrss=439808
FAIL: flatpak/test-run@system,deltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-prune.sh.test (Child process exited with code 1)
FAIL: flatpak/test-run@user,deltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-bundle@system-norevokefs.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@system-norevokefs,nodeltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@system,nodeltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@system-norevokefs,deltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-basic.sh.test (Child process exited with code 1)
FAIL: flatpak/test-run@user,nodeltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-bundle@user.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-bundle@system.wrap.test (Child process exited with code 1)

Traceback (most recent call last):
  File "/nix/store/pnfqk9c4w65jwyp0fcskawp404r2lvim-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1304, in <module>
    driver.run_tests()
  File "/nix/store/pnfqk9c4w65jwyp0fcskawp404r2lvim-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1179, in run_tests
    self.test_script()
  File "/nix/store/pnfqk9c4w65jwyp0fcskawp404r2lvim-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1175, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 2, in <module>
  File "/nix/store/pnfqk9c4w65jwyp0fcskawp404r2lvim-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 615, in succeed
    raise Exception(
Exception: command `gnome-desktop-testing-runner --timeout 3600 -d '/nix/store/g8wa7bj2n3wjmng0lz2gl9mzs0z2ylar-flatpak-1.12.2-installedTests/share'` failed (exit code 2)
clean up
kill machine (pid 8)
(0.00 seconds)
builder for '/nix/store/mg3w4mbdrq5pzkjyfn59n8glb6gx1cin-vm-test-run-flatpak-1.12.2.drv' failed with exit code 1
error: build of '/nix/store/mg3w4mbdrq5pzkjyfn59n8glb6gx1cin-vm-test-run-flatpak-1.12.2.drv' failed
```
