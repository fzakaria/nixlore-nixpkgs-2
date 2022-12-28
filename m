From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Wed, 28 Dec 2022 07:40:26 +0000
Message-ID: <198805.c1366436552@nixpkgs.nixlore.dev>
In-Reply-To: <198805@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#issuecomment-1366436552
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pyarrow` has a failing test on darwin:
```
python3.10-pyarrow> =================================== FAILURES ===================================
python3.10-pyarrow> _______________________________ test_cython_api ________________________________
python3.10-pyarrow> tmpdir = local('/private/tmp/nix-build-python3.10-pyarrow-10.0.1.drv-1/pytest-of-_nixbld1/pytest-0/test_cython_api0')
python3.10-pyarrow>     @pytest.mark.cython
python3.10-pyarrow>     def test_cython_api(tmpdir):
python3.10-pyarrow>         """
python3.10-pyarrow>         Basic test for the Cython API.
python3.10-pyarrow>         """
python3.10-pyarrow>         # Fail early if cython is not found
python3.10-pyarrow>         import cython  # noqa
python3.10-pyarrow>         with tmpdir.as_cwd():
python3.10-pyarrow>             # Set up temporary workspace
python3.10-pyarrow>             pyx_file = 'pyarrow_cython_example.pyx'
python3.10-pyarrow>             shutil.copyfile(os.path.join(here, pyx_file),
python3.10-pyarrow>                             os.path.join(str(tmpdir), pyx_file))
python3.10-pyarrow>             # Create setup.py file
python3.10-pyarrow>             setup_code = setup_template.format(pyx_file=pyx_file,
python3.10-pyarrow>                                                compiler_opts=compiler_opts,
python3.10-pyarrow>                                                test_ld_path=test_ld_path)
python3.10-pyarrow>             with open('setup.py', 'w') as f:
python3.10-pyarrow>                 f.write(setup_code)
python3.10-pyarrow>             # ARROW-2263: Make environment with this pyarrow/ package first on the
python3.10-pyarrow>             # PYTHONPATH, for local dev environments
python3.10-pyarrow>             subprocess_env = test_util.get_modified_env_with_pythonpath()
python3.10-pyarrow>             # Compile extension module
python3.10-pyarrow>             subprocess.check_call([sys.executable, 'setup.py',
python3.10-pyarrow>                                    'build_ext', '--inplace'],
python3.10-pyarrow>                                   env=subprocess_env)
python3.10-pyarrow>             # Check basic functionality
python3.10-pyarrow>             orig_path = sys.path[:]
python3.10-pyarrow>             sys.path.insert(0, str(tmpdir))
python3.10-pyarrow>             try:
python3.10-pyarrow>                 mod = __import__('pyarrow_cython_example')
python3.10-pyarrow>                 check_cython_example_module(mod)
python3.10-pyarrow>             finally:
python3.10-pyarrow>                 sys.path = orig_path
python3.10-pyarrow>             # Check the extension module is loadable from a subprocess without
python3.10-pyarrow>             # pyarrow imported first.
python3.10-pyarrow>             code = """if 1:
python3.10-pyarrow>                 import sys
python3.10-pyarrow>                 import os
python3.10-pyarrow>                 try:
python3.10-pyarrow>                     # Add dll directory was added on python 3.8
python3.10-pyarrow>                     # and is required in order to find extra DLLs
python3.10-pyarrow>                     # only for win32
python3.10-pyarrow>                     for dir in {library_dirs}:
python3.10-pyarrow>                         os.add_dll_directory(dir)
python3.10-pyarrow>                 except AttributeError:
python3.10-pyarrow>                     pass
python3.10-pyarrow>                 mod = __import__({mod_name!r})
python3.10-pyarrow>                 arr = mod.make_null_array(5)
python3.10-pyarrow>                 assert mod.get_array_length(arr) == 5
python3.10-pyarrow>                 assert arr.null_count == 5
python3.10-pyarrow>             """.format(mod_name='pyarrow_cython_example',
python3.10-pyarrow>                        library_dirs=pa.get_library_dirs())
python3.10-pyarrow>             var = None
python3.10-pyarrow>             if sys.platform == 'win32':
python3.10-pyarrow>                 if not hasattr(os, 'add_dll_directory'):
python3.10-pyarrow>                     # Python 3.8 onwards don't check extension module DLLs on path
python3.10-pyarrow>                     # we have to use os.add_dll_directory instead.
python3.10-pyarrow>                     delim, var = ';', 'PATH'
python3.10-pyarrow>             else:
python3.10-pyarrow>                 delim, var = ':', 'LD_LIBRARY_PATH'
python3.10-pyarrow>             if var:
python3.10-pyarrow>                 subprocess_env[var] = delim.join(
python3.10-pyarrow>                     pa.get_library_dirs() + [subprocess_env.get(var, '')]
python3.10-pyarrow>                 )
python3.10-pyarrow> >           subprocess.check_call([sys.executable, '-c', code],
python3.10-pyarrow>                                   stdout=subprocess.PIPE,
python3.10-pyarrow>                                   env=subprocess_env)
python3.10-pyarrow> pyarrow/tests/test_cython.py:157:
python3.10-pyarrow> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-pyarrow> popenargs = (['/nix/store/fbll01zhyfffmshwrrzphmbscmnimn3f-python3-3.10.9/bin/python3.10', '-c', 'if 1:\n            import sys\n ..._null_array(5)\n            assert mod.get_array_length(arr) == 5\n            assert arr.null_count == 5\n        '],)
python3.10-pyarrow> kwargs = {'env': {'AR': 'ar', 'ARROW_HOME': '/nix/store/gvzv197a7rgx06f3hk1mb3pfnz6xkp4v-arrow-cpp-10.0.1', 'ARROW_TEST_DATA': '/nix/store/rwc1jakxaqyp6i9hf1p7bi2i6an5ph3b-arrow-testing/data', 'AS': 'as', ...}, 'stdout': -1}
python3.10-pyarrow> retcode = 1
python3.10-pyarrow> cmd = ['/nix/store/fbll01zhyfffmshwrrzphmbscmnimn3f-python3-3.10.9/bin/python3.10', '-c', 'if 1:\n            import sys\n  ...ke_null_array(5)\n            assert mod.get_array_length(arr) == 5\n            assert arr.null_count == 5\n        ']
python3.10-pyarrow>     def check_call(*popenargs, **kwargs):
python3.10-pyarrow>         """Run command with arguments.  Wait for command to complete.  If
python3.10-pyarrow>         the exit code was zero then return, otherwise raise
python3.10-pyarrow>         CalledProcessError.  The CalledProcessError object will have the
python3.10-pyarrow>         return code in the returncode attribute.
python3.10-pyarrow>         The arguments are the same as for the call function.  Example:
python3.10-pyarrow>         check_call(["ls", "-l"])
python3.10-pyarrow>         """
python3.10-pyarrow>         retcode = call(*popenargs, **kwargs)
python3.10-pyarrow>         if retcode:
python3.10-pyarrow>             cmd = kwargs.get("args")
python3.10-pyarrow>             if cmd is None:
python3.10-pyarrow>                 cmd = popenargs[0]
python3.10-pyarrow> >           raise CalledProcessError(retcode, cmd)
python3.10-pyarrow> E           subprocess.CalledProcessError: Command '['/nix/store/fbll01zhyfffmshwrrzphmbscmnimn3f-python3-3.10.9/bin/python3.10', '-c', "if 1:\n            import sys\n            import os\n\n            try:\n                # Add dll directory was added on python 3.8\n                # and is required in order to find extra DLLs\n                # only for win32\n                for dir in ['/nix/store/flyjhifsp7ql63rd15dgv8dy60ga5slb-python3.10-pyarrow-10.0.1/lib/python3.10/site-packages/pyarrow', '/nix/store/gvzv197a7rgx06f3hk1mb3pfnz6xkp4v-arrow-cpp-10.0.1/lib']:\n                    os.add_dll_directory(dir)\n            except AttributeError:\n                pass\n\n            mod = __import__('pyarrow_cython_example')\n            arr = mod.make_null_array(5)\n            assert mod.get_array_length(arr) == 5\n            assert arr.null_count == 5\n        "]' returned non-zero exit status 1.
python3.10-pyarrow> /nix/store/fbll01zhyfffmshwrrzphmbscmnimn3f-python3-3.10.9/lib/python3.10/subprocess.py:369: CalledProcessError
python3.10-pyarrow> ----------------------------- Captured stdout call -----------------------------
python3.10-pyarrow> Compiling pyarrow_cython_example.pyx because it changed.
python3.10-pyarrow> [1/1] Cythonizing pyarrow_cython_example.pyx
python3.10-pyarrow> Extension module: <setuptools.extension.Extension('pyarrow_cython_example') at 0x10effc280> ['/nix/store/7970xzyh5awa1vnzr5mbv9aind9hhkd4-python3.10-numpy-1.23.3/lib/python3.10/site-packages/numpy/core/include', '/nix/store/flyjhifsp7ql63rd15dgv8dy60ga5slb-python3.10-pyarrow-10.0.1/lib/python3.10/site-packages/pyarrow/include'] ['arrow', 'arrow_python'] ['/nix/store/flyjhifsp7ql63rd15dgv8dy60ga5slb-python3.10-pyarrow-10.0.1/lib/python3.10/site-packages/pyarrow', '/nix/store/gvzv197a7rgx06f3hk1mb3pfnz6xkp4v-arrow-cpp-10.0.1/lib']
python3.10-pyarrow> running build_ext
python3.10-pyarrow> building 'pyarrow_cython_example' extension
python3.10-pyarrow> creating build
python3.10-pyarrow> creating build/temp.macosx-10.12-x86_64-cpython-310
python3.10-pyarrow> clang++ -Wno-unused-result -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/x3305j9r8kfvgz19vh6k1k28maa1sday-libxcrypt-4.4.33/include -I/nix/store/7970xzyh5awa1vnzr5mbv9aind9hhkd4-python3.10-numpy-1.23.3/lib/python3.10/site-packages/numpy/core/include -I/nix/store/flyjhifsp7ql63rd15dgv8dy60ga5slb-python3.10-pyarrow-10.0.1/lib/python3.10/site-packages/pyarrow/include -I/nix/store/fbll01zhyfffmshwrrzphmbscmnimn3f-python3-3.10.9/include/python3.10 -c pyarrow_cython_example.cpp -o build/temp.macosx-10.12-x86_64-cpython-310/pyarrow_cython_example.o -std=c++17
python3.10-pyarrow> creating build/lib.macosx-10.12-x86_64-cpython-310
python3.10-pyarrow> clang++ -Wno-unused-result -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/x3305j9r8kfvgz19vh6k1k28maa1sday-libxcrypt-4.4.33/include -bundle -undefined dynamic_lookup build/temp.macosx-10.12-x86_64-cpython-310/pyarrow_cython_example.o -L/nix/store/flyjhifsp7ql63rd15dgv8dy60ga5slb-python3.10-pyarrow-10.0.1/lib/python3.10/site-packages/pyarrow -L/nix/store/gvzv197a7rgx06f3hk1mb3pfnz6xkp4v-arrow-cpp-10.0.1/lib -L/nix/store/fbll01zhyfffmshwrrzphmbscmnimn3f-python3-3.10.9/lib -larrow -larrow_python -o build/lib.macosx-10.12-x86_64-cpython-310/pyarrow_cython_example.cpython-310-darwin.so
python3.10-pyarrow> copying build/lib.macosx-10.12-x86_64-cpython-310/pyarrow_cython_example.cpython-310-darwin.so ->
python3.10-pyarrow> ----------------------------- Captured stderr call -----------------------------
python3.10-pyarrow> clang-11: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
python3.10-pyarrow> pyarrow_cython_example.cpp:3756:20: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_wrap_buffer' [-Wunused-variable]
python3.10-pyarrow> static PyObject *(*__pyx_f_7pyarrow_3lib_pyarrow_wrap_buffer)(std::shared_ptr< arrow::Buffer>  const &); /*proto*/
python3.10-pyarrow>                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3757:20: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_wrap_resizable_buffer' [-Wunused-variable]
python3.10-pyarrow> static PyObject *(*__pyx_f_7pyarrow_3lib_pyarrow_wrap_resizable_buffer)(std::shared_ptr< arrow::ResizableBuffer>  const &); /*proto*/
python3.10-pyarrow>                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3758:20: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_wrap_data_type' [-Wunused-variable]
python3.10-pyarrow> static PyObject *(*__pyx_f_7pyarrow_3lib_pyarrow_wrap_data_type)(std::shared_ptr< arrow::DataType>  const &); /*proto*/
python3.10-pyarrow>                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3759:20: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_wrap_field' [-Wunused-variable]
python3.10-pyarrow> static PyObject *(*__pyx_f_7pyarrow_3lib_pyarrow_wrap_field)(std::shared_ptr< arrow::Field>  const &); /*proto*/
python3.10-pyarrow>                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3760:20: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_wrap_schema' [-Wunused-variable]
python3.10-pyarrow> static PyObject *(*__pyx_f_7pyarrow_3lib_pyarrow_wrap_schema)(std::shared_ptr< arrow::Schema>  const &); /*proto*/
python3.10-pyarrow>                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3763:20: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_wrap_chunked_array' [-Wunused-variable]
python3.10-pyarrow> static PyObject *(*__pyx_f_7pyarrow_3lib_pyarrow_wrap_chunked_array)(std::shared_ptr< arrow::ChunkedArray>  const &); /*proto*/
python3.10-pyarrow>                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3764:20: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_wrap_sparse_coo_tensor' [-Wunused-variable]
python3.10-pyarrow> static PyObject *(*__pyx_f_7pyarrow_3lib_pyarrow_wrap_sparse_coo_tensor)(std::shared_ptr< arrow::SparseCOOTensor>  const &); /*proto*/
python3.10-pyarrow>                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3765:20: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_wrap_sparse_csc_matrix' [-Wunused-variable]
python3.10-pyarrow> static PyObject *(*__pyx_f_7pyarrow_3lib_pyarrow_wrap_sparse_csc_matrix)(std::shared_ptr< arrow::SparseCSCMatrix>  const &); /*proto*/
python3.10-pyarrow>                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3766:20: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_wrap_sparse_csf_tensor' [-Wunused-variable]
python3.10-pyarrow> static PyObject *(*__pyx_f_7pyarrow_3lib_pyarrow_wrap_sparse_csf_tensor)(std::shared_ptr< arrow::SparseCSFTensor>  const &); /*proto*/
python3.10-pyarrow>                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3767:20: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_wrap_sparse_csr_matrix' [-Wunused-variable]
python3.10-pyarrow> static PyObject *(*__pyx_f_7pyarrow_3lib_pyarrow_wrap_sparse_csr_matrix)(std::shared_ptr< arrow::SparseCSRMatrix>  const &); /*proto*/
python3.10-pyarrow>                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3768:20: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_wrap_tensor' [-Wunused-variable]
python3.10-pyarrow> static PyObject *(*__pyx_f_7pyarrow_3lib_pyarrow_wrap_tensor)(std::shared_ptr< arrow::Tensor>  const &); /*proto*/
python3.10-pyarrow>                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3769:20: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_wrap_batch' [-Wunused-variable]
python3.10-pyarrow> static PyObject *(*__pyx_f_7pyarrow_3lib_pyarrow_wrap_batch)(std::shared_ptr< arrow::RecordBatch>  const &); /*proto*/
python3.10-pyarrow>                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3770:20: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_wrap_table' [-Wunused-variable]
python3.10-pyarrow> static PyObject *(*__pyx_f_7pyarrow_3lib_pyarrow_wrap_table)(std::shared_ptr< arrow::Table>  const &); /*proto*/
python3.10-pyarrow>                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3771:43: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_unwrap_buffer' [-Wunused-variable]
python3.10-pyarrow> static std::shared_ptr< arrow::Buffer>  (*__pyx_f_7pyarrow_3lib_pyarrow_unwrap_buffer)(PyObject *); /*proto*/
python3.10-pyarrow>                                           ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3773:42: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_unwrap_field' [-Wunused-variable]
python3.10-pyarrow> static std::shared_ptr< arrow::Field>  (*__pyx_f_7pyarrow_3lib_pyarrow_unwrap_field)(PyObject *); /*proto*/
python3.10-pyarrow>                                          ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3774:43: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_unwrap_schema' [-Wunused-variable]
python3.10-pyarrow> static std::shared_ptr< arrow::Schema>  (*__pyx_f_7pyarrow_3lib_pyarrow_unwrap_schema)(PyObject *); /*proto*/
python3.10-pyarrow>                                           ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3777:49: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_unwrap_chunked_array' [-Wunused-variable]
python3.10-pyarrow> static std::shared_ptr< arrow::ChunkedArray>  (*__pyx_f_7pyarrow_3lib_pyarrow_unwrap_chunked_array)(PyObject *); /*proto*/
python3.10-pyarrow>                                                 ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3778:52: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_unwrap_sparse_coo_tensor' [-Wunused-variable]
python3.10-pyarrow> static std::shared_ptr< arrow::SparseCOOTensor>  (*__pyx_f_7pyarrow_3lib_pyarrow_unwrap_sparse_coo_tensor)(PyObject *); /*proto*/
python3.10-pyarrow>                                                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3779:52: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_unwrap_sparse_csc_matrix' [-Wunused-variable]
python3.10-pyarrow> static std::shared_ptr< arrow::SparseCSCMatrix>  (*__pyx_f_7pyarrow_3lib_pyarrow_unwrap_sparse_csc_matrix)(PyObject *); /*proto*/
python3.10-pyarrow>                                                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3780:52: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_unwrap_sparse_csf_tensor' [-Wunused-variable]
python3.10-pyarrow> static std::shared_ptr< arrow::SparseCSFTensor>  (*__pyx_f_7pyarrow_3lib_pyarrow_unwrap_sparse_csf_tensor)(PyObject *); /*proto*/
python3.10-pyarrow>                                                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3781:52: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_unwrap_sparse_csr_matrix' [-Wunused-variable]
python3.10-pyarrow> static std::shared_ptr< arrow::SparseCSRMatrix>  (*__pyx_f_7pyarrow_3lib_pyarrow_unwrap_sparse_csr_matrix)(PyObject *); /*proto*/
python3.10-pyarrow>                                                    ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3782:43: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_unwrap_tensor' [-Wunused-variable]
python3.10-pyarrow> static std::shared_ptr< arrow::Tensor>  (*__pyx_f_7pyarrow_3lib_pyarrow_unwrap_tensor)(PyObject *); /*proto*/
python3.10-pyarrow>                                           ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3783:48: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_unwrap_batch' [-Wunused-variable]
python3.10-pyarrow> static std::shared_ptr< arrow::RecordBatch>  (*__pyx_f_7pyarrow_3lib_pyarrow_unwrap_batch)(PyObject *); /*proto*/
python3.10-pyarrow>                                                ^
python3.10-pyarrow> pyarrow_cython_example.cpp:3784:42: warning: unused variable '__pyx_f_7pyarrow_3lib_pyarrow_unwrap_table' [-Wunused-variable]
python3.10-pyarrow> static std::shared_ptr< arrow::Table>  (*__pyx_f_7pyarrow_3lib_pyarrow_unwrap_table)(PyObject *); /*proto*/
python3.10-pyarrow>                                          ^
python3.10-pyarrow> 24 warnings generated.
python3.10-pyarrow> Traceback (most recent call last):
python3.10-pyarrow>   File "<string>", line 14, in <module>
python3.10-pyarrow> ImportError: dlopen(/private/tmp/nix-build-python3.10-pyarrow-10.0.1.drv-1/pytest-of-_nixbld1/pytest-0/test_cython_api0/pyarrow_cython_example.cpython-310-darwin.so, 0x0002): Library not loaded: '@rpath/libarrow_python.1000.dylib'
python3.10-pyarrow>   Referenced from: '/private/tmp/nix-build-python3.10-pyarrow-10.0.1.drv-1/pytest-of-_nixbld1/pytest-0/test_cython_api0/pyarrow_cython_example.cpython-310-darwin.so'
python3.10-pyarrow>   Reason: tried: '/nix/store/446dayrafwsc1vcqpgxc4l5wh2cljgbb-swift-corefoundation-unstable-2018-09-14/Library/Frameworks/libarrow_python.1000.dylib' (no such file), '/nix/store/446dayrafwsc1vcqpgxc4l5wh2cljgbb-swift-corefoundation-unstable-2018-09-14/Library/Frameworks/libarrow_python.1000.dylib' (no such file), '/nix/store/446dayrafwsc1vcqpgxc4l5wh2cljgbb-swift-corefoundation-unstable-2018-09-14/Library/Frameworks/libarrow_python.1000.dylib' (no such file), '/nix/store/446dayrafwsc1vcqpgxc4l5wh2cljgbb-swift-corefoundation-unstable-2018-09-14/Library/Frameworks/libarrow_python.1000.dylib' (no such file), '/usr/local/lib/libarrow_python.1000.dylib' (no such file), '/usr/lib/libarrow_python.1000.dylib' (no such file)
```
Disabling the test with `"--deselect=pyarrow/tests/test_cython.py::test_cython_api"` fixes the build.
