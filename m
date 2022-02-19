From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_flatpak:_1.12.4_=E2=86=92_1.12.6?=
Date: Sat, 19 Feb 2022 12:04:41 +0000
Message-ID: <160866.c1046002385@nixpkgs.nixlore.dev>
In-Reply-To: <160866@nixpkgs.nixlore.dev>
References: <160866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160866#issuecomment-1046002385
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flatpak tests failing:

```diff
-SUMMARY: total=49; passed=47; skipped=0; failed=2; user=1136.0s; system=641.7s; maxrss=439060
+SUMMARY: total=50; passed=47; skipped=0; failed=3; user=1138.7s; system=584.6s; maxrss=439120
+FAIL: flatpak/test-history.sh.test (Child process exited with code 1)
 FAIL: flatpak/test-prune.sh.test (Child process exited with code 1)
 FAIL: flatpak/test-seccomp.sh.test (Child process exited with code 1)
```

(history is a new test, opened https://github.com/flatpak/flatpak/issues/4774)

xdg-desktop-portal:

```diff
-SUMMARY: total=6; passed=4; skipped=0; failed=2; user=0.1s; system=0.2s; maxrss=6532
+SUMMARY: total=6; passed=4; skipped=0; failed=2; user=0.1s; system=0.1s; maxrss=6664
 FAIL: xdg-desktop-portal/test-document-fuse.sh.test (Child process exited with code 127)
 FAIL: xdg-desktop-portal/test-portals.test (Child process killed by signal 6)
```

ostree:

```diff
@@ -1,3 +1,4 @@
-SUMMARY: total=121; passed=119; skipped=0; failed=2; user=240.7s; system=92.4s; maxrss=108408
+SUMMARY: total=122; passed=119; skipped=0; failed=3; user=261.2s; system=95.3s; maxrss=108428
 FAIL: libostree/test-basic-user.sh.test (Child process exited with code 1)
 FAIL: libostree/test-basic-user-only.sh.test (Child process exited with code 1)
+FAIL: libostree/test-cli-extensions.sh.test (Child process exited with code 1)
```

(cli-extensions is a new test, [reported](https://github.com/ostreedev/ostree/issues/2553))
