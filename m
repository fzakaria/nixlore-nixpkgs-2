From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jax requires jaxlib at runtime
Date: Fri, 29 Sep 2023 23:42:05 +0000
Message-ID: <258089.c1741585271@nixpkgs.nixlore.dev>
In-Reply-To: <258089@nixpkgs.nixlore.dev>
References: <258089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258089#issuecomment-1741585271
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I disabled tests in the first place is because they are annoyingly slow (~50 minutes) and h.n.o's linux builders (amd64 & aarch64), as well as my local Zen 3 builder, currently crash reliably in various tests in  `tests_sparse.py`.

https://hydra.nixos.org/build/236948549
https://hydra.nixos.org/build/236947391
```
tests/sparse_test.py ..................................................s [ 88%]
ssssssssssssssssssss.................................................... [ 88%]
..............ssssssssssssssssssss..................s.ss.........Fatal Python error: Segmentation fault

Current thread 0x00007ffff7e93740 (most recent call first):
  File "/build/source/jax/_src/compiler.py", line 251 in backend_compile
  File "/build/source/jax/_src/profiler.py", line 314 in wrapper
  File "/build/source/jax/_src/compiler.py", line 289 in compile_or_get_cached
  File "/build/source/jax/_src/interpreters/pxla.py", line 2518 in _cached_compilation
  File "/build/source/jax/_src/interpreters/pxla.py", line 2611 in from_hlo
  File "/build/source/jax/_src/interpreters/pxla.py", line 2263 in compile
  File "/build/source/jax/_src/dispatch.py", line 153 in xla_primitive_callable
  File "/build/source/jax/_src/util.py", line 256 in cached
  File "/build/source/jax/_src/util.py", line 263 in wrapper
  File "/build/source/jax/_src/dispatch.py", line 120 in apply_primitive
  File "/build/source/jax/_src/core.py", line 821 in process_primitive
  File "/build/source/jax/_src/core.py", line 389 in bind_with_trace
  File "/build/source/jax/_src/core.py", line 386 in bind
  File "/build/source/jax/_src/lax/slicing.py", line 421 in scatter_add
  File "/build/source/jax/_src/ops/scatter.py", line 125 in _scatter_impl
  File "/build/source/jax/_src/ops/scatter.py", line 78 in _scatter_update
  File "/build/source/jax/_src/numpy/array_methods.py", line 518 in add
  File "/build/source/jax/experimental/sparse/bcoo.py", line 208 in _bcoo_todense_impl
  File "/build/source/jax/_src/core.py", line 821 in process_primitive
  File "/build/source/jax/_src/core.py", line 389 in bind_with_trace
  File "/build/source/jax/_src/core.py", line 386 in bind
  File "/build/source/jax/experimental/sparse/bcoo.py", line 190 in _bcoo_todense
  File "/build/source/jax/experimental/sparse/bcoo.py", line 174 in bcoo_todense
  File "/build/source/jax/experimental/sparse/bcoo.py", line 2647 in todense
  File "/build/source/tests/sparse_test.py", line 2066 in test_bcoo_broadcast_in_dim
  File "/nix/store/2qsf9npffzv0cdrd4jzaczv29kl1rj9z-python3.10-absl-py-1.4.0/lib/python3.10/site-packages/absl/testing/parameterized.py", line 318 in bound_param_test
  File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/unittest/case.py", line 549 in _callTestMethod
  File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/unittest/case.py", line 591 in run
  File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/unittest/case.py", line 650 in __call__
  File "/nix/store/s3rq2p38bq0pcyqfmikhdjc7crl5411z-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/unittest.py", line 333 in runtest
  File "/nix/store/s3rq2p38bq0pcyqfmikhdjc7crl5411z-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/runner.py", line 169 in pytest_runtest_call
  File "/nix/store/fif9irpy193aw3hni5zcs75nlvhsmy42-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_callers.py", line 80 in _multicall
  File "/nix/store/fif9irpy193aw3hni5zcs75nlvhsmy42-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_manager.py", line 112 in _hookexec
  File "/nix/store/fif9irpy193aw3hni5zcs75nlvhsmy42-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 433 in __call__
  File "/nix/store/s3rq2p38bq0pcyqfmikhdjc7crl5411z-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/runner.py", line 262 in <lambda>
  File "/nix/store/s3rq2p38bq0pcyqfmikhdjc7crl5411z-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/runner.py", line 341 in from_call
  File "/nix/store/s3rq2p38bq0pcyqfmikhdjc7crl5411z-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/runner.py", line 261 in call_runtest_hook
  File "/nix/store/s3rq2p38bq0pcyqfmikhdjc7crl5411z-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/runner.py", line 222 in call_and_report
  File "/nix/store/s3rq2p38bq0pcyqfmikhdjc7crl5411z-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/runner.py", line 133 in runtestprotocol
  File "/nix/store/s3rq2p38bq0pcyqfmikhdjc7crl5411z-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/runner.py", line 114 in pytest_runtest_protocol
  File "/nix/store/fif9irpy193aw3hni5zcs75nlvhsmy42-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_callers.py", line 80 in _multicall
  File "/nix/store/fif9irpy193aw3hni5zcs75nlvhsmy42-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_manager.py", line 112 in _hookexec
  File "/nix/store/fif9irpy193aw3hni5zcs75nlvhsmy42-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 433 in __call__
  File "/nix/store/s3rq2p38bq0pcyqfmikhdjc7crl5411z-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/main.py", line 349 in pytest_runtestloop
  File "/nix/store/fif9irpy193aw3hni5zcs75nlvhsmy42-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_callers.py", line 80 in _multicall
  File "/nix/store/fif9irpy193aw3hni5zcs75nlvhsmy42-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_manager.py", line 112 in _hookexec
  File "/nix/store/fif9irpy193aw3hni5zcs75nlvhsmy42-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 433 in __call__
  File "/nix/store/s3rq2p38bq0pcyqfmikhdjc7crl5411z-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/main.py", line 324 in _main
  File "/nix/store/s3rq2p38bq0pcyqfmikhdjc7crl5411z-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/main.py", line 270 in wrap_session
  File "/nix/store/s3rq2p38bq0pcyqfmikhdjc7crl5411z-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/main.py", line 317 in pytest_cmdline_main
  File "/nix/store/fif9irpy193aw3hni5zcs75nlvhsmy42-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_callers.py", line 80 in _multicall
  File "/nix/store/fif9irpy193aw3hni5zcs75nlvhsmy42-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_manager.py", line 112 in _hookexec
  File "/nix/store/fif9irpy193aw3hni5zcs75nlvhsmy42-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 433 in __call__
  File "/nix/store/s3rq2p38bq0pcyqfmikhdjc7crl5411z-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/config/__init__.py", line 166 in main
  File "/nix/store/s3rq2p38bq0pcyqfmikhdjc7crl5411z-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/config/__init__.py", line 189 in console_main
  File "/nix/store/s3rq2p38bq0pcyqfmikhdjc7crl5411z-python3.10-pytest-7.4.0/lib/python3.10/site-packages/pytest/__main__.py", line 5 in <module>
  File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/runpy.py", line 86 in _run_code
  File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/runpy.py", line 196 in _run_module_as_main

Extension modules: numpy.core._multiarray_umath, numpy.core._multiarray_tests, numpy.linalg._umath_linalg, numpy.fft._pocketfft_internal, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._mt19937, numpy.random.mtrand, numpy.random._philox, numpy.random._pcg64, numpy.random._sfc64, numpy.random._generator, jaxlib.cpu_feature_guard, PIL._imaging, scipy._lib._ccallback_c, scipy.special._ufuncs_cxx, scipy.special._ufuncs, scipy.special._specfun, scipy.special._comb, scipy.linalg._fblas, scipy.linalg._flapack, scipy.linalg.cython_lapack, scipy.linalg._cythonized_array_utils, scipy.linalg._solve_toeplitz, scipy.linalg._decomp_lu_cython, scipy.linalg._matfuncs_sqrtm_triu, scipy.linalg.cython_blas, scipy.linalg._matfuncs_expm, scipy.linalg._decomp_update, scipy.sparse._sparsetools, _csparsetools, scipy.sparse._csparsetools, scipy.sparse.linalg._isolve._iterative, scipy.sparse.linalg._dsolve._superlu, scipy.sparse.linalg._eigen.arpack._arpack, scipy.sparse.csgraph._tools, scipy.sparse.csgraph._shortest_path, scipy.sparse.csgraph._traversal, scipy.sparse.csgraph._min_spanning_tree, scipy.sparse.csgraph._flow, scipy.sparse.csgraph._matching, scipy.sparse.csgraph._reordering, scipy.linalg._flinalg, scipy.special._ellip_harm_2, numpy.linalg.lapack_lite, scipy.integrate._odepack, scipy.integrate._quadpack, scipy.integrate._vode, scipy.integrate._dop, scipy.integrate._lsoda, scipy.optimize._minpack2, scipy.optimize._group_columns, scipy._lib.messagestream, scipy.optimize._trlib._trlib, scipy.optimize._lbfgsb, _moduleTNC, scipy.optimize._moduleTNC, scipy.optimize._cobyla, scipy.optimize._slsqp, scipy.optimize._minpack, scipy.optimize._lsq.givens_elimination, scipy.optimize._zeros, scipy.optimize.__nnls, scipy.optimize._highs.cython.src._highs_wrapper, scipy.optimize._highs._highs_wrapper, scipy.optimize._highs.cython.src._highs_constants, scipy.optimize._highs._highs_constants, scipy.linalg._interpolative, scipy.optimize._bglu_dense, scipy.optimize._lsap, scipy.spatial._ckdtree, scipy.spatial._qhull, scipy.spatial._voronoi, scipy.spatial._distance_wrap, scipy.spatial._hausdorff, scipy.spatial.transform._rotation, scipy.optimize._direct, scipy.cluster._vq, scipy.cluster._hierarchy, scipy.cluster._optimal_leaf_ordering, scipy.ndimage._nd_image, _ni_label, scipy.ndimage._ni_label, scipy.special.cython_special, scipy.stats._stats, scipy.stats.beta_ufunc, scipy.stats._boost.beta_ufunc, scipy.stats.binom_ufunc, scipy.stats._boost.binom_ufunc, scipy.stats.nbinom_ufunc, scipy.stats._boost.nbinom_ufunc, scipy.stats.hypergeom_ufunc, scipy.stats._boost.hypergeom_ufunc, scipy.stats.ncf_ufunc, scipy.stats._boost.ncf_ufunc, scipy.stats.ncx2_ufunc, scipy.stats._boost.ncx2_ufunc, scipy.stats.nct_ufunc, scipy.stats._boost.nct_ufunc, scipy.stats.skewnorm_ufunc, scipy.stats._boost.skewnorm_ufunc, scipy.stats.invgauss_ufunc, scipy.stats._boost.invgauss_ufunc, scipy.interpolate._fitpack, scipy.interpolate.dfitpack, scipy.interpolate._bspl, scipy.interpolate._ppoly, scipy.interpolate.interpnd, scipy.interpolate._rbfinterp_pythran, scipy.interpolate._rgi_cython, scipy.stats._biasedurn, scipy.stats._levy_stable.levyst, scipy.stats._stats_pythran, scipy._lib._uarray._uarray, scipy.stats._statlib, scipy.stats._sobol, scipy.stats._qmc_cy, scipy.stats._mvn, scipy.stats._rcont.rcont, scipy.signal._sigtools, scipy.signal._max_len_seq_inner, scipy.signal._upfirdn_apply, scipy.signal._spline, scipy.signal._sosfilt, scipy.signal._spectral, scipy.signal._peak_finding_utils (total: 127)
/nix/store/fw2zkp57474jdlrqn6yyzai4ij3715la-pytest-check-hook/nix-support/setup-hook: line 53:  2452 Segmentation fault      (core dumped) /nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/bin/python3.10 -m pytest -k "not test_custom_linear_solve_aux and not testKde3 and not testKde5 and not testKde6" -W ignore::DeprecationWarning tests/
/nix/store/3pfjacvdg9f491lfqc9qb2d0nknx73fb-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
```
With jax being a dependency to tensorflow-bin, and me maintaing a number of downstream consumers, I really want jax to succeed on hydra, so I'll follow up with a PR to disable those tests for the time being.
