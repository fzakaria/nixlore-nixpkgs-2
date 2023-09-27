From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax: remove pytest-xdist
Date: Wed, 27 Sep 2023 21:18:41 +0000
Message-ID: <255992.c1738092345@nixpkgs.nixlore.dev>
In-Reply-To: <255992@nixpkgs.nixlore.dev>
References: <255992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255992#issuecomment-1738092345
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, does seem to line up... weirdly it builds fine for me locally, and the failure
```
tests/sparse_test.py ..................................................s [ 88%]
ssssssssssssssssssss..................Fatal Python error: Aborted

Current thread 0x00007ffff78a3740 (most recent call first):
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
  File "/build/source/jax/experimental/sparse/csr.py", line 335 in _csr_fromdense
  File "/build/source/tests/sparse_test.py", line 340 in <lambda>
  File "/build/source/tests/sparse_test.py", line 343 in test_csr_fromdense
  File "/nix/store/zgdnm7vifcjm61g3k1g01qfrk037icdz-python3.10-absl-py-1.4.0/lib/python3.10/site-packages/absl/testing/parameterized.py", line 318 in bound_param_test
  File "/nix/store/lx8vhp4fxclp494svlfis3sb2g8z4l9h-python3-3.10.12/lib/python3.10/unittest/case.py", line 549 in _callTestMethod
  File "/nix/store/lx8vhp4fxclp494svlfis3sb2g8z4l9h-python3-3.10.12/lib/python3.10/unittest/case.py", line 591 in run
  File "/nix/store/lx8vhp4fxclp494svlfis3sb2g8z4l9h-python3-3.10.12/lib/python3.10/unittest/case.py", line 650 in __call__
  File "/nix/store/yl17g92a32lpb013vaigx5q5js94mdn5-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/unittest.py", line 333 in runtest
  File "/nix/store/yl17g92a32lpb013vaigx5q5js94mdn5-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/runner.py", line 169 in pytest_runtest_call
  File "/nix/store/7m8bcdlivqw78qi5c4s38nqn5ngw78m8-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_callers.py", line 80 in _multicall
  File "/nix/store/7m8bcdlivqw78qi5c4s38nqn5ngw78m8-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_manager.py", line 112 in _hookexec
  File "/nix/store/7m8bcdlivqw78qi5c4s38nqn5ngw78m8-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 433 in __call__
  File "/nix/store/yl17g92a32lpb013vaigx5q5js94mdn5-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/runner.py", line 262 in <lambda>
  File "/nix/store/yl17g92a32lpb013vaigx5q5js94mdn5-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/runner.py", line 341 in from_call
  File "/nix/store/yl17g92a32lpb013vaigx5q5js94mdn5-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/runner.py", line 261 in call_runtest_hook
  File "/nix/store/yl17g92a32lpb013vaigx5q5js94mdn5-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/runner.py", line 222 in call_and_report
  File "/nix/store/yl17g92a32lpb013vaigx5q5js94mdn5-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/runner.py", line 133 in runtestprotocol
  File "/nix/store/yl17g92a32lpb013vaigx5q5js94mdn5-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/runner.py", line 114 in pytest_runtest_protocol
  File "/nix/store/7m8bcdlivqw78qi5c4s38nqn5ngw78m8-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_callers.py", line 80 in _multicall
  File "/nix/store/7m8bcdlivqw78qi5c4s38nqn5ngw78m8-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_manager.py", line 112 in _hookexec
  File "/nix/store/7m8bcdlivqw78qi5c4s38nqn5ngw78m8-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 433 in __call__
  File "/nix/store/yl17g92a32lpb013vaigx5q5js94mdn5-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/main.py", line 349 in pytest_runtestloop
  File "/nix/store/7m8bcdlivqw78qi5c4s38nqn5ngw78m8-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_callers.py", line 80 in _multicall
  File "/nix/store/7m8bcdlivqw78qi5c4s38nqn5ngw78m8-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_manager.py", line 112 in _hookexec
  File "/nix/store/7m8bcdlivqw78qi5c4s38nqn5ngw78m8-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 433 in __call__
  File "/nix/store/yl17g92a32lpb013vaigx5q5js94mdn5-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/main.py", line 324 in _main
  File "/nix/store/yl17g92a32lpb013vaigx5q5js94mdn5-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/main.py", line 270 in wrap_session
  File "/nix/store/yl17g92a32lpb013vaigx5q5js94mdn5-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/main.py", line 317 in pytest_cmdline_main
  File "/nix/store/7m8bcdlivqw78qi5c4s38nqn5ngw78m8-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_callers.py", line 80 in _multicall
  File "/nix/store/7m8bcdlivqw78qi5c4s38nqn5ngw78m8-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_manager.py", line 112 in _hookexec
  File "/nix/store/7m8bcdlivqw78qi5c4s38nqn5ngw78m8-python3.10-pluggy-1.2.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 433 in __call__
  File "/nix/store/yl17g92a32lpb013vaigx5q5js94mdn5-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/config/__init__.py", line 166 in main
  File "/nix/store/yl17g92a32lpb013vaigx5q5js94mdn5-python3.10-pytest-7.4.0/lib/python3.10/site-packages/_pytest/config/__init__.py", line 189 in console_main
  File "/nix/store/yl17g92a32lpb013vaigx5q5js94mdn5-python3.10-pytest-7.4.0/lib/python3.10/site-packages/pytest/__main__.py", line 5 in <module>
  File "/nix/store/lx8vhp4fxclp494svlfis3sb2g8z4l9h-python3-3.10.12/lib/python3.10/runpy.py", line 86 in _run_code
  File "/nix/store/lx8vhp4fxclp494svlfis3sb2g8z4l9h-python3-3.10.12/lib/python3.10/runpy.py", line 196 in _run_module_as_main

Extension modules: numpy.core._multiarray_umath, numpy.core._multiarray_tests, numpy.linalg._umath_linalg, numpy.fft._pocketfft_internal, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._mt19937, numpy.random.mtrand, numpy.random._philox, numpy.random._pcg64, numpy.random._sfc64, numpy.random._generator, jaxlib.cpu_feature_guard, PIL._imaging, scipy._lib._ccallback_c, scipy.special._ufuncs_cxx, scipy.special._ufuncs, scipy.special._specfun, scipy.special._comb, scipy.linalg._fblas, scipy.linalg._flapack, scipy.linalg.cython_lapack, scipy.linalg._cythonized_array_utils, scipy.linalg._solve_toeplitz, scipy.linalg._decomp_lu_cython, scipy.linalg._matfuncs_sqrtm_triu, scipy.linalg.cython_blas, scipy.linalg._matfuncs_expm, scipy.linalg._decomp_update, scipy.sparse._sparsetools, _csparsetools, scipy.sparse._csparsetools, scipy.sparse.linalg._isolve._iterative, scipy.sparse.linalg._dsolve._superlu, scipy.sparse.linalg._eigen.arpack._arpack, scipy.sparse.csgraph._tools, scipy.sparse.csgraph._shortest_path, scipy.sparse.csgraph._traversal, scipy.sparse.csgraph._min_spanning_tree, scipy.sparse.csgraph._flow, scipy.sparse.csgraph._matching, scipy.sparse.csgraph._reordering, scipy.linalg._flinalg, scipy.special._ellip_harm_2, numpy.linalg.lapack_lite, scipy.integrate._odepack, scipy.integrate._quadpack, scipy.integrate._vode, scipy.integrate._dop, scipy.integrate._lsoda, scipy.optimize._minpack2, scipy.optimize._group_columns, scipy._lib.messagestream, scipy.optimize._trlib._trlib, scipy.optimize._lbfgsb, _moduleTNC, scipy.optimize._moduleTNC, scipy.optimize._cobyla, scipy.optimize._slsqp, scipy.optimize._minpack, scipy.optimize._lsq.givens_elimination, scipy.optimize._zeros, scipy.optimize.__nnls, scipy.optimize._highs.cython.src._highs_wrapper, scipy.optimize._highs._highs_wrapper, scipy.optimize._highs.cython.src._highs_constants, scipy.optimize._highs._highs_constants, scipy.linalg._interpolative, scipy.optimize._bglu_dense, scipy.optimize._lsap, scipy.spatial._ckdtree, scipy.spatial._qhull, scipy.spatial._voronoi, scipy.spatial._distance_wrap, scipy.spatial._hausdorff, scipy.spatial.transform._rotation, scipy.optimize._direct, scipy.cluster._vq, scipy.cluster._hierarchy, scipy.cluster._optimal_leaf_ordering, scipy.ndimage._nd_image, _ni_label, scipy.ndimage._ni_label, scipy.special.cython_special, scipy.stats._stats, scipy.stats.beta_ufunc, scipy.stats._boost.beta_ufunc, scipy.stats.binom_ufunc, scipy.stats._boost.binom_ufunc, scipy.stats.nbinom_ufunc, scipy.stats._boost.nbinom_ufunc, scipy.stats.hypergeom_ufunc, scipy.stats._boost.hypergeom_ufunc, scipy.stats.ncf_ufunc, scipy.stats._boost.ncf_ufunc, scipy.stats.ncx2_ufunc, scipy.stats._boost.ncx2_ufunc, scipy.stats.nct_ufunc, scipy.stats._boost.nct_ufunc, scipy.stats.skewnorm_ufunc, scipy.stats._boost.skewnorm_ufunc, scipy.stats.invgauss_ufunc, scipy.stats._boost.invgauss_ufunc, scipy.interpolate._fitpack, scipy.interpolate.dfitpack, scipy.interpolate._bspl, scipy.interpolate._ppoly, scipy.interpolate.interpnd, scipy.interpolate._rbfinterp_pythran, scipy.interpolate._rgi_cython, scipy.stats._biasedurn, scipy.stats._levy_stable.levyst, scipy.stats._stats_pythran, scipy._lib._uarray._uarray, scipy.stats._statlib, scipy.stats._sobol, scipy.stats._qmc_cy, scipy.stats._mvn, scipy.stats._rcont.rcont, scipy.signal._sigtools, scipy.signal._max_len_seq_inner, scipy.signal._upfirdn_apply, scipy.signal._spline, scipy.signal._sosfilt, scipy.signal._spectral, scipy.signal._peak_finding_utils (total: 127)
/nix/store/ssgbaqclxxqpisq19461q4h7zp16bknm-pytest-check-hook/nix-support/setup-hook: line 53:  2452 Aborted                 (core dumped) /nix/store/lx8vhp4fxclp494svlfis3sb2g8z4l9h-python3-3.10.12/bin/python3.10 -m pytest -k "not test_custom_linear_solve_aux and not testKde3 and not testKde5 and not testKde6" -W ignore::DeprecationWarning tests/
/nix/store/vr6wwdxkmyy44sg0gwxi10b8fc5zhwz0-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
```
does not seem to be directly related. OTOH it seems like it's always failing on the same test, which ought to help with debugging.

What's the recommended way to debug/reproduce failures on Hydra?
