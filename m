From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {macs2: drop, macs3: init at 3.1.0}
Date: Sun, 13 Dec 2026 13:04:22 +0000
Message-ID: <595180.c7672741958@nixpkgs.nixlore.dev>
In-Reply-To: <595180@nixpkgs.nixlore.dev>
References: <595180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595180#issuecomment-7672741958
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jackrosenberg for the PR and @ethancedwards8  for the initial review.
I spent a whole day digging into the test failures with AI assistance; these are the conclusions and a diff that passes the full suite.

**Why pytest found nothing:**

- The PyPI sdist ships no `test/`; the suite only exists in the GitHub repo.
- The GitHub archive misses the SIMDe submodule at `MACS3/fermi-lite/lib`; without `fetchSubmodules = true` the build dies in `ksw.c` (`lib/x86/sse2.h` not found). The sdist has that copy, which is why your fetchPypi version compiles.
- The hook runs `python -m pytest`, which puts the source root on `sys.path`; unpacked pure Python modules shadow the installed ones and fail on `cython.cimports`.
- `preCheck = "rm -r MACS3";` restores what upstream CI gets from a console-script run against a pip-installed package.
- `test_thread_lifecycle.py` overwrites `PYTHONPATH` in its subprocess probes (same line on main); the probes lose the dependency store paths, 19 failures.
- The one-line `postPatch` keeps the inherited value, like the helper in `test/conftest.py` already does.

```nix
postPatch = ''
  substituteInPlace test/test_thread_lifecycle.py \
    --replace-fail "env['PYTHONPATH'] = str(package_root) + os.pathsep + str(root / 'test')" \
      "env['PYTHONPATH'] = os.pathsep.join(x for x in [str(package_root), str(root / 'test'), env.get('PYTHONPATH')] if x)"
'';
```

**hmmlearn blocks the eval on darwin:**

- `broken = stdenv.hostPlatform.isDarwin;` no longer matches reality: forced real build, 294 tests pass on aarch64-darwin and on x86_64-linux.
- The diff below narrows it to x86_64-darwin, the only platform left to Hydra here.

**Evidence:**

- aarch64-darwin, Python 3.14: 4905 passed, 367 skipped by the suite's own policy (tests marked `slow`, same run as upstream CI), no failures.
- x86_64-linux (remote builder): 4926 passed, 346 skipped, no failures.
- `macs3 --version` prints 3.1.0; `callpeak` on the bundled CTCF pair built the model with d=36 and 36411 peaks; zlib links from the store.
- `__darwinAllowLocalNetworking` is dropped in the diff; the suite passes without it.

I can maintain this package. Take the hunks you want.

**Changes to `pkgs/by-name/ma/macs3/package.nix` from your version:**

```diff
-  fetchPypi,
-  python3,
+  fetchFromGitHub,
+  nix-update-script,
   python3Packages,
   zlib,
 }:
@@
-  src = fetchPypi {
-    inherit (finalAttrs)
-      pname
-      version
-      ;
-    hash = "sha256-quVIuGq2UnF9yigfouM2RfwdyAkSZMy/fOCc+KE1MuA=";
-  };
+  # The PyPI sdist ships no test suite, so use the GitHub release archive.
+  # MACS3/fermi-lite/lib is a submodule (SIMDe) the build needs.
+  src = fetchFromGitHub {
+    owner = "macs3-project";
+    repo = "MACS";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-G/Ts0OPzYs4KRkPWe1KiPRltdJiHqxuO43tD7ql/Lmk=";
+    fetchSubmodules = true;
+  };
 
-  buildInputs = [ zlib ];
-  build-system = with python3.pkgs; [
+  build-system = with python3Packages; [
     cython
     numpy
     setuptools
   ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     numpy
     scipy
     pandas
     anndata
     hmmlearn
     scikit-learn
   ];
+
+  buildInputs = [ zlib ];
 
-  __darwinAllowLocalNetworking = true;
-
-  nativeCheckInputs = with python3.pkgs; [
-    # pytest
-    # unittestCheckHook
-    pytestCheckHook
-  ];
-
-  # none work :(
-  # pytestFlags = ["test/"];
-  # enabledTestPaths = [
-  #   "test"
-  # ];
-  # doCheck = false;
-  # unittestFlagsArray = [
-  #   "-s"
-  #   "test"
-  # ];
+  # test_thread_lifecycle.py overwrites PYTHONPATH for its subprocess
+  # probes instead of extending it, so they lose the store paths of the
+  # dependencies that the check environment propagates. Upstream code has
+  # the same line on main, where a flat site-packages hides the problem.
+  # Keep the inherited value, like the helper in test/conftest.py does.
+  postPatch = ''
+    substituteInPlace test/test_thread_lifecycle.py \
+      --replace-fail "env['PYTHONPATH'] = str(package_root) + os.pathsep + str(root / 'test')" \
+        "env['PYTHONPATH'] = os.pathsep.join(x for x in [str(package_root), str(root / 'test'), env.get('PYTHONPATH')] if x)"
+  '';
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  # `python -m pytest` puts the source root on sys.path, so the unpacked
+  # MACS3 package would shadow the installed one. The pure Python sources
+  # fail to import outside a Cython build; drop them so the tests use the
+  # compiled, installed package, like upstream CI that pip-installs first.
+  preCheck = ''
+    rm -r MACS3
+  '';
+
+  pytestFlags = [
+    "--runxfail"
+  ];
 
   pythonImportsCheck = [ "MACS3" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
@@
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ mimame ];
   };
 })
```

**And in `pkgs/development/python-modules/hmmlearn/default.nix`:**

```diff
-    # last successful hydra build on darwin was in 2025
-    broken = stdenv.hostPlatform.isDarwin;
+    # builds and passes its test suite on aarch64-darwin;
+    # x86_64-darwin has had no successful hydra build for a long time
+    broken = stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isDarwin;
```
