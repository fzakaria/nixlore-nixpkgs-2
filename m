From: "joe2xyz" <joe2xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Sat, 02 Mar 2024 16:45:01 +0000
Message-ID: <188719.c1974847849@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-1974847849
X-GitHub-Login: joe2xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mweinelt and @serpent213 ,

I can confirm - I have exactly the same problem. Have you been able to resolve it?

Thank you.
```
Mar 02 15:51:27 frig python3.11[8563]: [2024-03-02 15:51:22] frigate.app                    INFO    : Output process started: 8595
Mar 02 15:51:27 frig python3.11[8563]: [2024-03-02 15:51:22] frigate.app                    INFO    : Camera processor started for name_of_your_camera: 8605
Mar 02 15:51:27 frig python3.11[8563]: [2024-03-02 15:51:22] frigate.app                    INFO    : Capture process started for name_of_your_camera: 8611
Mar 02 15:51:27 frig python3.11[8586]: Fatal Python error: Segmentation fault
Mar 02 15:51:27 frig python3.11[8586]: Thread 0x00007f470f7fe6c0 (most recent call first):
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/threading.py", line 327 in wait
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/multiprocessing/queues.py", line 231 in _feed
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/threading.py", line 982 in run
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/threading.py", line 1045 in _bootstrap_inner
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/threading.py", line 1002 in _bootstrap
Mar 02 15:51:27 frig python3.11[8586]: Current thread 0x00007f47b5111740 (most recent call first):
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/h8pyg044fj7azhrs4fmdbagww22ka83h-python3.11-tensorflow-2.13.0/lib/python3.11/site-packages/tensorflow/lite/python/interpreter.py", line 513 in __init__
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/zd30rz4wn9cr26spi6vdmlyis04nr8vl-frigate-0.13.2/lib/python3.11/site-packages/frigate/detectors/plugins/edgetpu_tfl.py", line 43 in __init__
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/zd30rz4wn9cr26spi6vdmlyis04nr8vl-frigate-0.13.2/lib/python3.11/site-packages/frigate/detectors/__init__.py", line 18 in create_detector
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/zd30rz4wn9cr26spi6vdmlyis04nr8vl-frigate-0.13.2/lib/python3.11/site-packages/frigate/object_detection.py", line 53 in __init__
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/zd30rz4wn9cr26spi6vdmlyis04nr8vl-frigate-0.13.2/lib/python3.11/site-packages/frigate/object_detection.py", line 102 in run_detector
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/multiprocessing/process.py", line 108 in run
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/multiprocessing/process.py", line 314 in _bootstrap
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/multiprocessing/popen_fork.py", line 71 in _launch
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/multiprocessing/popen_fork.py", line 19 in __init__
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/multiprocessing/context.py", line 281 in _Popen
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/multiprocessing/context.py", line 224 in _Popen
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/multiprocessing/process.py", line 121 in start
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/zd30rz4wn9cr26spi6vdmlyis04nr8vl-frigate-0.13.2/lib/python3.11/site-packages/frigate/object_detection.py", line 183 in start_or_restart
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/zd30rz4wn9cr26spi6vdmlyis04nr8vl-frigate-0.13.2/lib/python3.11/site-packages/frigate/object_detection.py", line 151 in __init__
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/zd30rz4wn9cr26spi6vdmlyis04nr8vl-frigate-0.13.2/lib/python3.11/site-packages/frigate/app.py", line 453 in start_detectors
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/zd30rz4wn9cr26spi6vdmlyis04nr8vl-frigate-0.13.2/lib/python3.11/site-packages/frigate/app.py", line 683 in start
Mar 02 15:51:27 frig python3.11[8586]:   File "/nix/store/zd30rz4wn9cr26spi6vdmlyis04nr8vl-frigate-0.13.2/lib/python3.11/site-packages/frigate/__main__.py", line 17 in <module>
Mar 02 15:51:27 frig python3.11[8586]:   File "<frozen runpy>", line 88 in _run_code
Mar 02 15:51:27 frig python3.11[8586]:   File "<frozen runpy>", line 198 in _run_module_as_main
Mar 02 15:51:27 frig python3.11[8586]: Extension modules: markupsafe._speedups, psutil._psutil_linux, psutil._psutil_posix, playhouse._sqlite_ext, greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_p
rimitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_clocal, gevent._gevent_cqueue, numpy.core._multiar
ray_umath, numpy.core._multiarray_tests, numpy.linalg._umath_linalg, numpy.fft._pocketfft_internal, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._mt19937, numpy.random.mtrand, numpy.random._philox, numpy.random._pcg64, nu
mpy.random._sfc64, numpy.random._generator, matplotlib._c_internal_utils, PIL._imaging, matplotlib._path, kiwisolver._cext, matplotlib._image, pydantic.typing, pydantic.errors, pydantic.version, pydantic.utils, pydantic.class_validators, pydantic.config, pydantic.color,
pydantic.datetime_parse, pydantic.validators, pydantic.networks, pydantic.types, pydantic.json, pydantic.error_wrappers, pydantic.fields, pydantic.parse, pydantic.schema, pydantic.main, pydantic.dataclasses, pydantic.annotated_types, pydantic.decorator, pydantic.env_sett
ings, pydantic.tools, pydantic, _cffi_backend, cv2, yaml._yaml, _ruamel_yaml, google.protobuf.pyext._message, tensorflow.python.framework.fast_tensor_util, h5py._errors, h5py.defs, h5py._objects, h5py.h5, h5py.utils, h5py.h5t, h5py.h5s, h5py.h5ac, h5py.h5p, h5py.h5r, h5p
y._proxy, h5py._conv, h5py.h5z, h5py.h5a, h5py.h5d, h5py.h5ds, h5py.h5g, h5py.h5i, h5py.h5f, h5py.h5fd, h5py.h5pl, h5py.h5o, h5py.h5l, h5py._selector, scipy._lib._ccallback_c, scipy.sparse._sparsetools, _csparsetools, scipy.sparse._csparsetools, scipy.linalg._fblas, scip
y.linalg._flapack, scipy.linalg.cython_lapack, scipy.linalg._cythonized_array_utils, scipy.linalg._solve_toeplitz, scipy.linalg._flinalg, scipy.linalg._decomp_lu_cython, scipy.linalg._matfuncs_sqrtm_triu, scipy.linalg.cython_blas, scipy.linalg._matfuncs_expm, scipy.linal
g._decomp_update, scipy.sparse.linalg._dsolve._superlu, scipy.sparse.linalg._eigen.arpack._arpack, scipy.sparse.csgraph._tools, scipy.sparse.csgraph._shortest_path, scipy.sparse.csgraph._traversal, scipy.sparse.csgraph._min_spanning_tree, scipy.sparse.csgraph._flow, scip
y.sparse.csgraph._matching, scipy.sparse.csgraph._reordering, lxml._elementpath, lxml.etree, lxml.builder, setproctitle._setproctitle, scipy.ndimage._nd_image, scipy.special._ufuncs_cxx, scipy.special._ufuncs, scipy.special._specfun, scipy.special._comb, scipy.special._e
llip_harm_2, _ni_label, scipy.ndimage._ni_label, scipy.spatial._ckdtree, scipy._lib.messagestream, scipy.spatial._qhull, scipy.spatial._voronoi, scipy.spatial._distance_wrap, scipy.spatial._hausdorff, scipy.spatial.transform._rotation, scipy.optimize._minpack2, scipy.opt
imize._group_columns, scipy.optimize._trlib._trlib, scipy.optimize._lbfgsb, _moduleTNC, scipy.optimize._moduleTNC, scipy.optimize._cobyla, scipy.optimize._slsqp, scipy.optimize._minpack, scipy.optimize._lsq.givens_elimination, scipy.optimize._zeros, scipy.optimize._highs
.cython.src._highs_wrapper, scipy.optimize._highs._highs_wrapper, scipy.optimize._highs.cython.src._highs_constants, scipy.optimize._highs._highs_constants, scipy.linalg._interpolative, scipy.optimize._bglu_dense, scipy.optimize._lsap, scipy.optimize._direct, scipy.integ
rate._odepack, scipy.integrate._quadpack, scipy.integrate._vode, scipy.integrate._dop, scipy.integrate._lsoda, scipy.special.cython_special, scipy.stats._stats, scipy.stats.beta_ufunc, scipy.stats._boost.beta_ufunc, scipy.stats.binom_ufunc, scipy.stats._boost.binom_ufunc
, scipy.stats.nbinom_ufunc, scipy.stats._boost.nbinom_ufunc, scipy.stats.hypergeom_ufunc, scipy.stats._boost.hypergeom_ufunc, scipy.stats.ncf_ufunc, scipy.stats._boost.ncf_ufunc, scipy.stats.ncx2_ufunc, scipy.stats._boost.ncx2_ufunc, scipy.stats.nct_ufunc, scipy.stats._b
oost.nct_ufunc, scipy.stats.skewnorm_ufunc, scipy.stats._boost.skewnorm_ufunc, scipy.stats.invgauss_ufunc, scipy.stats._boost.invgauss_ufunc, scipy.interpolate._fitpack, scipy.interpolate.dfitpack, scipy.interpolate._bspl, scipy.interpolate._ppoly, scipy.interpolate.inte
rpnd, scipy.interpolate._rbfinterp_pythran, scipy.interpolate._rgi_cython, scipy.stats._biasedurn, scipy.stats._levy_stable.levyst, scipy.stats._stats_pythran, scipy._lib._uarray._uarray, scipy.stats._ansari_swilk_statistics, scipy.stats._sobol, scipy.stats._qmc_cy, scip
y.stats._mvn, scipy.stats._rcont.rcont, scipy.stats._unuran.unuran_wrapper (total: 192)
Mar 02 15:51:43 frig python3.11[8563]: [2024-03-02 15:51:43] frigate.watchdog               INFO    : Detection appears to have stopped. Exiting Frigate...
Mar 02 15:51:43 frig python3.11[8563]: [2024-03-02 15:51:43] frigate.app                    INFO    : Stopping...
Mar 02 15:51:43 frig python3.11[8563]: [2024-03-02 15:51:43] frigate.storage                INFO    : Exiting storage maintainer...
Mar 02 15:51:43 frig python3.11[8563]: [2024-03-02 15:51:43] frigate.ptz.autotrack          INFO    : Exiting autotracker...
Mar 02 15:51:43 frig python3.11[8563]: [2024-03-02 15:51:43] frigate.watchdog               INFO    : Exiting watchdog...
Mar 02 15:51:43 frig python3.11[8563]: [2024-03-02 15:51:43] frigate.record.cleanup         INFO    : Exiting recording cleanup...
Mar 02 15:51:43 frig python3.11[8563]: [2024-03-02 15:51:43] frigate.stats                  INFO    : Exiting stats emitter...
Mar 02 15:51:43 frig python3.11[8563]: [2024-03-02 15:51:43] frigate.events.cleanup         INFO    : Exiting event cleanup...
Mar 02 15:51:43 frig python3.11[8563]: [2024-03-02 15:51:43] frigate.object_processing      INFO    : Exiting object processor...
Mar 02 15:51:43 frig python3.11[8563]: [2024-03-02 15:51:43] frigate.events.maintainer      INFO    : Exiting event processor...
Mar 02 15:51:43 frig python3.11[8563]: [2024-03-02 15:51:43] frigate.comms.ws               INFO    : Exiting websocket client...
Mar 02 15:51:43 frig python3.11[8563]: [2024-03-02 15:51:43] peewee.sqliteq                 INFO    : writer received shutdown request, exiting.
Mar 02 15:51:43 frig python3.11[8563]: [2024-03-02 15:51:43] watchdog.name_of_your_camera   INFO    : Terminating the existing ffmpeg process...
Mar 02 15:51:43 frig python3.11[8563]: [2024-03-02 15:51:43] watchdog.name_of_your_camera   INFO    : Waiting for ffmpeg to exit gracefully...
Mar 02 15:51:44 frig python3.11[8563]: [2024-03-02 15:51:44] frigate.output                 INFO    : exiting output process...
```
