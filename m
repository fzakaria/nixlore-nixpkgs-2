From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib-build: share fetch derivation between different build derivations
Date: Mon, 10 Apr 2023 23:12:27 +0000
Message-ID: <221390.c1502454970@nixpkgs.nixlore.dev>
In-Reply-To: <221390@nixpkgs.nixlore.dev>
References: <221390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221390#issuecomment-1502454970
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Errors appear to be unrelated:
```
error: builder for '/nix/store/2kxa419f2dqajmcig8x3yw89h4clq9hm-python3.10-numpyro-0.11.0.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'numpyro-0.11.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/numpyro-0.11.0/dist /build/numpyro-0.11.0
       > Processing ./numpyro-0.11.0-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement jaxlib>=0.4 (from numpyro) (from versions: none)
       > ERROR: No matching distribution found for jaxlib>=0.4
       >
       For full logs, run 'nix log /nix/store/2kxa419f2dqajmcig8x3yw89h4clq9hm-python3.10-numpyro-0.11.0.drv'.
error: 1 dependencies of derivation '/nix/store/if8fdiykkkfwznlh4qd3jdza1r72a88i-python3.10-arviz-0.15.0.drv' failed to build
error: builder for '/nix/store/ymk3i85v7s1a2000z2i64yp4hms6b3nb-python3.11-numpyro-0.11.0.drv' failed with exit code 1;
       last 10 log lines:
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/numpyro-0.11.0/dist /build/numpyro-0.11.0
       > Processing ./numpyro-0.11.0-py3-none-any.whl
       > Requirement already satisfied: jax>=0.4 in /nix/store/4liq7fd7w8sq7z6h5qjcnxg6nl9q1cxh-python3.11-jax-0.4.1/lib/python3.11/site-packages (from numpyro==0.11.0) (0.4.1)
       > ERROR: Could not find a version that satisfies the requirement jaxlib>=0.4 (from numpyro) (from versions: none)
       > ERROR: No matching distribution found for jaxlib>=0.4
       >
       For full logs, run 'nix log /nix/store/ymk3i85v7s1a2000z2i64yp4hms6b3nb-python3.11-numpyro-0.11.0.drv'.
error: builder for '/nix/store/gp49caxnzj4gkyz2j07g10rx44y6909s-python3.11-jmp-unstable-2021-10-03.drv' failed with exit code 1;
       last 10 log lines:
       >      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/3hcvx2ac8ls2b1zmf28697d4iksgn90s-python3-3.11.2/lib/python3.11/dataclasses.py", line 1210, in wrap
       >     return _process_class(cls, init, repr, eq, order, unsafe_hash,
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/3hcvx2ac8ls2b1zmf28697d4iksgn90s-python3-3.11.2/lib/python3.11/dataclasses.py", line 958, in _process_class
       >     cls_fields.append(_get_field(cls, name, type, kw_only))
       >                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/3hcvx2ac8ls2b1zmf28697d4iksgn90s-python3-3.11.2/lib/python3.11/dataclasses.py", line 815, in _get_field
       >     raise ValueError(f'mutable default {type(f.default)} for field '
       > ValueError: mutable default <class 'numpy.ndarray'> for field counter is not allowed: use default_factory
       For full logs, run 'nix log /nix/store/gp49caxnzj4gkyz2j07g10rx44y6909s-python3.11-jmp-unstable-2021-10-03.drv'.
error: 1 dependencies of derivation '/nix/store/vhmi5m95khp33wlbsihfzbpx4g79sjfl-python3.11-dm-haiku-0.0.9.drv' failed to build
error: builder for '/nix/store/nf3lda0jyb1i6nk0gprj4jzxgyz49mx0-python3.10-pytensor-2.10.1.drv' failed with exit code 1;
       last 10 log lines:
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR tests/link/numba/test_elemwise.py::test_fused_elemwise_benchmark
       > = 1334 passed, 39 skipped, 14 deselected, 17 xfailed, 2 xpassed, 246 warnings, 1 error in 1295.55s (0:21:35) =
       > 0.7123582192147246
       > 0.7123582192147246
       > 0.7123582192147246
       > 0.7123582192147246
       > /nix/store/sw36plhp82916wwg6i6097rkzza7d950-stdenv-linux/setup: line 1594: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/nf3lda0jyb1i6nk0gprj4jzxgyz49mx0-python3.10-pytensor-2.10.1.drv'.
error: 2 dependencies of derivation '/nix/store/ds0w79shb4wjvkbm8glqh7ga15dgp917-python3.10-pymc-5.0.2.drv' failed to build
error: builder for '/nix/store/d9sphr454bjs30b015r8pkpbldpdj9cp-python3.10-cvxpy-1.3.0.drv' failed with exit code 1;
       last 10 log lines:
       > 11  +7.389e+00  +7.389e+00  +4e-07  3e-06  6e-07  2e-05  1e-07  0.7833  9e-03   1  0  0 |  1  1
       > 12  +7.389e+00  +7.389e+00  +1e-07  7e-07  1e-07  5e-06  3e-08  0.7814  1e-02   1  0  0 |  1  1
       > 13  +7.389e+00  +7.389e+00  +2e-08  2e-07  3e-08  1e-06  6e-09  0.7833  5e-02   1  0  0 |  2  1
       > 14  +7.389e+00  +7.389e+00  +6e-09  4e-08  7e-09  3e-07  1e-09  0.7833  1e-04   0  0  0 |  0  1
       > 15  +7.389e+00  +7.389e+00  +1e-09  9e-09  2e-09  6e-08  3e-10  0.7833  9e-03   1  0  0 |  1  1
       >
       > OPTIMAL (within feastol=8.9e-09, reltol=1.7e-10, abstol=1.2e-09).
       > Runtime: 0.000135 seconds.
       >
       > /nix/store/sw36plhp82916wwg6i6097rkzza7d950-stdenv-linux/setup: line 1594: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/d9sphr454bjs30b015r8pkpbldpdj9cp-python3.10-cvxpy-1.3.0.drv'.
error: 1 dependencies of derivation '/nix/store/gf57nhj6nvd695zi3rf9w5kingswicmz-python3.10-jaxopt-0.5.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vjrjbp99d30b57zgicqa2xhag22hb9bg-python3.10-blackjax-0.9.6.drv' failed to build
error: 4 dependencies of derivation '/nix/store/ph3dxi015vigq9v85sg3n13wsz8s1gbh-python3.10-bambi-0.10.0.drv' failed to build
error: builder for '/nix/store/p22wcrlz7v9dp0vmsvki3gra6sz1fyjg-python3.11-cvxpy-1.3.0.drv' failed with exit code 1;
       last 10 log lines:
       > 11  +7.389e+00  +7.389e+00  +4e-07  3e-06  6e-07  2e-05  1e-07  0.7833  9e-03   1  0  0 |  1  1
       > 12  +7.389e+00  +7.389e+00  +1e-07  7e-07  1e-07  5e-06  3e-08  0.7814  1e-02   1  0  0 |  1  1
       > 13  +7.389e+00  +7.389e+00  +2e-08  2e-07  3e-08  1e-06  6e-09  0.7833  5e-02   1  0  0 |  2  1
       > 14  +7.389e+00  +7.389e+00  +6e-09  4e-08  7e-09  3e-07  1e-09  0.7833  1e-04   0  0  0 |  0  1
       > 15  +7.389e+00  +7.389e+00  +1e-09  9e-09  2e-09  6e-08  3e-10  0.7833  9e-03   1  0  0 |  1  1
       >
       > OPTIMAL (within feastol=8.9e-09, reltol=1.7e-10, abstol=1.2e-09).
       > Runtime: 0.000353 seconds.
       >
       > /nix/store/sw36plhp82916wwg6i6097rkzza7d950-stdenv-linux/setup: line 1594: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/p22wcrlz7v9dp0vmsvki3gra6sz1fyjg-python3.11-cvxpy-1.3.0.drv'.
error: 1 dependencies of derivation '/nix/store/inivgn4vjh08ms0bwda32x593mc9dc9i-python3.11-jaxopt-0.5.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y03pnl4dwqdrpc9nshgcjh42za96cac0-python3.11-blackjax-0.9.6.drv' failed to build
error: 12 dependencies of derivation '/nix/store/hfgfwq1lvm801pgyjdsphmlbsh7cibmi-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bwmi4zplg5kg69gfwib1iqfdggs1h2gy-review-shell.drv' failed to build
```
