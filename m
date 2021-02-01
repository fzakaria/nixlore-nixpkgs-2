From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.hnix fails to build on macOS
Date: Mon, 01 Feb 2021 12:48:33 +0000
Message-ID: <111562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111562
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Fails to build to do a failing system call in the tests

**To Reproduce**
```
$  nix build -f. haskellPackages.hnix           
Failed to find a machine for remote build!
derivation: 5k8f28jw1q9wgzr7vv24pza2xbqw85gv-hnix-store-core-0.4.1.0.drv
required (system, features): (x86_64-darwin, )
1 available machines:
(systems, maxjobs, supportedFeatures, mandatoryFeatures)
(x86_64-linux, 1, big-parallel, kvm, )
error: builder for '/nix/store/5k8f28jw1q9wgzr7vv24pza2xbqw85gv-hnix-store-core-0.4.1.0.drv' failed with exit code 1;
       last 10 log lines:
       >     create test files (0.43s)
       >       readCreateProcess: ls "/proc/65598/fd" (exit 2): failed
       >   golden
       >     derivation roundtrip of tests/samples/example0.drv:                                                        OK
       >     derivation roundtrip of tests/samples/example1.drv:                                                        OK
       >
       > 1 out of 36 tests failed (0.82s)
       > Test suite format-tests: FAIL
       > Test suite logged to: dist/test/hnix-store-core-0.4.1.0-format-tests.log
       > 0 of 1 test suites (0 of 1 test cases) passed.
       For full logs, run 'nix log /nix/store/5k8f28jw1q9wgzr7vv24pza2xbqw85gv-hnix-store-core-0.4.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/cwzn25xbc8aw8s333d1r6n3bdshgvr31-hnix-0.12.0.1.drv' failed to build
```
**Expected behavior**
hnix should build

**Notify maintainers**
@peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111562
