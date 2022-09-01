From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.treex: Enable more tests
Date: Thu, 01 Sep 2022 22:53:36 +0000
Message-ID: <183961.c1234867157@nixpkgs.nixlore.dev>
In-Reply-To: <183961@nixpkgs.nixlore.dev>
References: <183961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183961#issuecomment-1234867157
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the elegy failure:
```
error: builder for '/nix/store/c8gi68lk2d1jrqnhxx934jr6f10pi977-python3.10-elegy-0.8.6.drv' failed with exit code 1;
       last 10 log lines:
       > no configure script, doing nothing
       > building
       > Executing pipBuildPhase
       > Creating a wheel...
       > WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
       > Processing /build/source
       >   Running command Preparing metadata (pyproject.toml)
       >   Preparing metadata (pyproject.toml) ... done
       > ERROR: Package 'elegy' requires a different Python: 3.10.6 not in '<3.10,>=3.7'
       >
       For full logs, run 'nix log /nix/store/c8gi68lk2d1jrqnhxx934jr6f10pi977-python3.10-elegy-0.8.6.drv'.
error: builder for '/nix/store/vm60ab0f1s34wlclrqb339b45gyf24kq-python3.9-elegy-0.8.6.drv' failed with exit code 1;
       last 10 log lines:
       > =========================== short test summary info ============================
       > FAILED tests/data/dataset_test.py::DataLoaderTestCase::test_basic - Attribute...
       > FAILED tests/data/dataset_test.py::DataLoaderTestCase::test_custom_batch_fn
       > FAILED tests/data/dataset_test.py::DataLoaderTestCase::test_loader_from_array
       > FAILED tests/data/dataset_test.py::DataLoaderTestCase::test_multi_item_ds - A...
       > FAILED tests/data/dataset_test.py::DataLoaderTestCase::test_multiprocessed - ...
       > FAILED tests/data/dataset_test.py::DataLoaderTestCase::test_prefetch - Attrib...
       > FAILED tests/data/dataset_test.py::DataLoaderTestCase::test_shuffled - Attrib...
       > FAILED tests/data/dataset_test.py::DataLoaderTestCase::test_worker_type - Att...
       > ===== 8 failed, 43 passed, 6 skipped, 1 deselected, 38 warnings in 15.20s ======
       For full logs, run 'nix log /nix/store/vm60ab0f1s34wlclrqb339b45gyf24kq-python3.9-elegy-0.8.6.drv'.
error: 2 dependencies of derivation '/nix/store/dn0marvqpw24584cmzlnzr5pv1ivppyl-review-shell.drv' failed to build
```
elegy is a pre-existing failure though, so we don't need to worry about that in this PR.
