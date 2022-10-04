From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.distrax: mark broken
Date: Tue, 04 Oct 2022 14:11:29 +0000
Message-ID: <194429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194429
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**python310Packages.distrax: mark broken**

My naive fixing attempt went like this:
* 443 unit tests failing, sample:
  > AttributeError: module 'jax.core' has no attribute 'unitvar'

  - After a naive bump of jax to `0.3.21`, fails as:
    - > AttributeError: module 'jax' has no attribute '_src'
       - breaks `chex-0.1.4` as => logs: https://termbin.com/aq8ey
         - `chex-0.1.5` is available. But a single unit test errors as:
             >`AssertsChexifyTest.test_uninspected_checks`
             > chex/_src/asserts_chexify_test.py:179: AssertionError
             logs: https://termbin.com/17y2
           - On skipping `test_uninspected_checks`, `chex` & `jax`  builds. But `distrax` fails:
             > AttributeError: module 'jax.core' has no attribute 'unitvar'

             logs: https://termbin.com/14ty2

* Goal is to avoid **false positive** in upstream builds.
  - Please, feel free to propose a fix in a **new** PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194429
base-commit: d51fd786208f51fbaf36099778a942b915515adf
