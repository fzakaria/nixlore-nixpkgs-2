From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pyarrow: fix build
Date: Tue, 04 Apr 2023 03:56:16 +0000
Message-ID: <224466.c1495310795@nixpkgs.nixlore.dev>
In-Reply-To: <224466@nixpkgs.nixlore.dev>
References: <224466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224466#issuecomment-1495310795
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar result for me on Darwin, but it doesn't seem that the errors are related to this PR, and `pyarrow` does build.
```
% nix-review pr https://github.com/NixOS/nixpkgs/pull/224466
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/224466/head:refs/nixpkgs-review/1
remote: Enumerating objects: 131, done.
remote: Counting objects: 100% (106/106), done.
remote: Compressing objects: 100% (45/45), done.
remote: Total 131 (delta 72), reused 78 (delta 60), pack-reused 25
Receiving objects: 100% (131/131), 291.68 KiB | 1.23 MiB/s, done.
Resolving deltas: 100% (72/72), completed with 32 local objects.
From https://github.com/NixOS/nixpkgs
   5d1909fe9f5..8bdead55075  master                -> refs/nixpkgs-review/0
   89d7cda873b..cebe5de8aff  refs/pull/224466/head -> refs/nixpkgs-review/1
$ git worktree add /Users/smancill/.cache/nixpkgs-review/pr-224466/nixpkgs 8bdead55075dbfe3403d5aa71113e11885c98dff
Preparing worktree (detached HEAD 8bdead55075)
Updating files: 100% (34341/34341), done.
HEAD is now at 8bdead55075 Merge pull request #224450 from wineee/wps-upd
$ nix-env --option system x86_64-darwin -f /Users/smancill/.cache/nixpkgs-review/pr-224466/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff cebe5de8aff7c8de800a8c8636b339e11ba695bc
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-darwin -f /Users/smancill/.cache/nixpkgs-review/pr-224466/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
103 packages updated:
databricks-sql-cli easyocr intensity-normalization khoj napari ome-zarr openai parquet-tools python3.10-apache-beam python3.10-aplpy python3.10-autofaiss python3.10-awswrangler python3.10-batchgenerators python3.10-bsuite python3.10-casa-formats-io python3.10-clifford python3.10-dalle-mini python3.10-dask python3.10-dask-awkward python3.10-dask-gateway python3.10-dask-glm python3.10-dask-image python3.10-dask-jobqueue python3.10-dask-ml python3.10-dask-mpi python3.10-dask-yarn python3.10-databricks-sql-connector python3.10-datafusion python3.10-datasets python3.10-datashader python3.10-db-dtypes python3.10-devito python3.10-distributed python3.10-dm-sonnet python3.10-dremel3dpy python3.10-easyocr python3.10-embedding-reader python3.10-env-canada python3.10-evaluate python3.10-glymur python3.10-google-cloud-bigquery python3.10-handout python3.10-ibis-framework python3.10-image-match python3.10-imagecorruptions python3.10-imageio python3.10-intake python3.10-intake-parquet python3.10-intensity-normalization python3.10-moviepy python3.10-napari python3.10-napari-console python3.10-napari-svg python3.10-ome-zarr python3.10-pandas-stubs python3.10-pims python3.10-psd-tools python3.10-pyarrow python3.10-pyFFTW python3.10-pyvista python3.10-pywick python3.10-qiskit python3.10-qiskit-machine-learning python3.10-recordlinkage python3.10-rl-coach python3.10-rlax python3.10-runway-python python3.10-scikit-image python3.10-sentence-transformers python3.10-sfepy python3.10-slicedimage python3.10-spacy-transformers python3.10-sparse python3.10-spectral-cube python3.10-stanza python3.10-streamz python3.10-stumpy python3.10-stytra python3.10-tensorflow-datasets python3.10-test-tube python3.10-tifffile python3.10-tokenizers python3.10-transformers python3.10-vqgan-jax-unstable python3.10-whisper python3.11-apache-beam python3.11-autofaiss python3.11-awswrangler python3.11-databricks-sql-connector python3.11-datafusion python3.11-datasets python3.11-db-dtypes python3.11-embedding-reader python3.11-evaluate python3.11-google-cloud-bigquery python3.11-ibis-framework python3.11-pyarrow python3.11-recordlinkage python3.11-tokenizers python3.11-transformers streamlit visidata whisper

$ nix --experimental-features nix-command build --no-link --keep-going --no-allow-import-from-derivation -f /Users/smancill/.cache/nixpkgs-review/pr-224466/build.nix
error: builder for '/nix/store/3ci2a4ba1nvsi7jwhvbfx3piccnixbh3-python3.10-duckdb-engine-0.6.9.drv' failed with exit code 1;
       last 10 log lines:
       > Successfully built duckdb-engine
       > Finished creating a wheel...
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /private/tmp/nix-build-python3.10-duckdb-engine-0.6.9.drv-0/source/dist /private/tmp/nix-build-python3.10-duckdb-engine-0.6.9.drv-0/source
       > Processing ./duckdb_engine-0.6.9-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement sqlalchemy<2.0.0,>=1.3.19 (from duckdb-engine) (from versions: none)
       > ERROR: No matching distribution found for sqlalchemy<2.0.0,>=1.3.19
       >
       For full logs, run 'nix log /nix/store/3ci2a4ba1nvsi7jwhvbfx3piccnixbh3-python3.10-duckdb-engine-0.6.9.drv'.
error: builder for '/nix/store/6aqwvqb0vmr6j8ddl07j6y4774lrr6xi-python3.11-duckdb-engine-0.6.9.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /private/tmp/nix-build-python3.11-duckdb-engine-0.6.9.drv-0/source/dist /private/tmp/nix-build-python3.11-duckdb-engine-0.6.9.drv-0/source
       > Processing ./duckdb_engine-0.6.9-py3-none-any.whl
       > Requirement already satisfied: duckdb>=0.4.0 in /nix/store/lyxga5ij0mdhfbxl11s6xvk3nknjskar-python3.11-duckdb-0.7.1/lib/python3.11/site-packages (from duckdb-engine==0.6.9) (0.7.1)
       > Requirement already satisfied: numpy in /nix/store/ha8g0ymy8l4101jda353l3yw77wp8kgj-python3.11-numpy-1.24.2/lib/python3.11/site-packages (from duckdb-engine==0.6.9) (1.24.2)
       > ERROR: Could not find a version that satisfies the requirement sqlalchemy<2.0.0,>=1.3.19 (from duckdb-engine) (from versions: none)
       > ERROR: No matching distribution found for sqlalchemy<2.0.0,>=1.3.19
       >
       For full logs, run 'nix log /nix/store/6aqwvqb0vmr6j8ddl07j6y4774lrr6xi-python3.11-duckdb-engine-0.6.9.drv'.
error: builder for '/nix/store/rzb424v9092gz6wg12k1v724kmb0lfii-parquet-tools-0.2.12.drv' failed with exit code 1;
       last 10 log lines:
       > tests/test_util.py::TestGetDataframeFromObjs::test_s3_wildcard_file
       > tests/test_util.py::TestGetDataframeFromObjs::test_local_and_s3_files
       >   /nix/store/70ps8m7jbyk9nf2l91sj9mgi4g98b1xr-python3.10-halo-0.0.31/lib/python3.10/site-packages/halo/halo.py:497: DeprecationWarning: setDaemon() is deprecated, set the daemon attribute instead
       >     self._spinner_thread.setDaemon(True)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_inspect.py::test_excute_simple - AssertionError: assert '\n##########...ved: -5%)\n\n' == '\n##########...ve...
       > =========== 1 failed, 44 passed, 2 deselected, 7 warnings in 28.98s ============
       > /nix/store/6gdwmd9kqi3niwwkw1lix9aahq5ab89k-stdenv-darwin/setup: line 1602: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/rzb424v9092gz6wg12k1v724kmb0lfii-parquet-tools-0.2.12.drv'.
error: builder for '/nix/store/lyv6p8qc843dvv6kl8lr7hp8gl97krwr-python3.10-dask-awkward-2023.1.0.drv' failed with exit code 1;
       last 10 log lines:
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > SKIPPED [1] tests/test_distributed.py:5: could not import 'distributed': No module named 'distributed'
       > FAILED tests/test_core.py::test_raise_in_finalize - TypeError: meta must be an instance of an Awkward Array.
       > FAILED tests/test_core.py::test_is_typetracer - AttributeError: 'Numpy' object has no attribute 'known_shape'. Did you mean...
       > FAILED tests/test_core.py::test_meta_or_identity - AttributeError: 'TypeTracer' object has no attribute 'known_shape'. Did you...
       > FAILED tests/test_core.py::test_to_meta - AttributeError: 'TypeTracer' object has no attribute 'known_shape'. Did you...
       > = 4 failed, 271 passed, 1 skipped, 12 deselected, 2 warnings in 82.03s (0:01:22) =
       > /nix/store/6gdwmd9kqi3niwwkw1lix9aahq5ab89k-stdenv-darwin/setup: line 1602: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/lyv6p8qc843dvv6kl8lr7hp8gl97krwr-python3.10-dask-awkward-2023.1.0.drv'.
error: builder for '/nix/store/17jznfkyr6xy4l1jcfkirdwyngssrh95-python3.11-apache-beam-2.45.0.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR apache_beam/runners/portability/portable_runner_test.py::PortableRunnerTestWithExternalEnv::test_teststream_pardo_timers - RuntimeError: Failed to bind to address [::]:0; set GRPC_VERBOSITY=debug en...
       > ERROR apache_beam/runners/portability/portable_runner_test.py::PortableRunnerTestWithExternalEnv::test_windowed_pardo_state_timers - RuntimeError: Failed to bind to address [::]:0; set GRPC_VERBOSITY=debug en...
       > ERROR apache_beam/runners/portability/portable_runner_test.py::PortableRunnerTestWithExternalEnv::test_windowing - RuntimeError: Failed to bind to address [::]:0; set GRPC_VERBOSITY=debug en...
       > ERROR apache_beam/utils/multi_process_shared_test.py::MultiProcessSharedTest::test_call - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
       > ERROR apache_beam/utils/multi_process_shared_test.py::MultiProcessSharedTest::test_connect - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
       > ERROR apache_beam/utils/multi_process_shared_test.py::MultiProcessSharedTest::test_error - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
       > ERROR apache_beam/utils/multi_process_shared_test.py::MultiProcessSharedTest::test_no_method - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
       > ERROR apache_beam/utils/multi_process_shared_test.py::MultiProcessSharedTest::test_release - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
       > = 471 failed, 4576 passed, 1014 skipped, 4432 warnings, 70 errors in 2610.59s (0:43:30) =
       > /nix/store/6gdwmd9kqi3niwwkw1lix9aahq5ab89k-stdenv-darwin/setup: line 1602: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/17jznfkyr6xy4l1jcfkirdwyngssrh95-python3.11-apache-beam-2.45.0.drv'.
error: builder for '/nix/store/g2g6nidxpz6pgd9lsp488kk7zph1d4fa-python3.10-datashader-0.14.4.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR datashader/tests/test_dask.py - ValueError: setting an array element with a sequence. The requested array h...
       > ERROR datashader/tests/test_dask.py - ValueError: setting an array element with a sequence. The requested array h...
       > ERROR datashader/tests/test_dask.py - ValueError: setting an array element with a sequence. The requested array h...
       > ERROR datashader/tests/test_dask.py - ValueError: setting an array element with a sequence. The requested array h...
       > ERROR datashader/tests/test_dask.py - ValueError: setting an array element with a sequence. The requested array h...
       > ERROR datashader/tests/test_dask.py - ValueError: setting an array element with a sequence. The requested array h...
       > ERROR datashader/tests/test_dask.py - ValueError: setting an array element with a sequence. The requested array h...
       > ERROR datashader/tests/test_dask.py - ValueError: setting an array element with a sequence. The requested array h...
       > = 164 failed, 246 passed, 44 skipped, 970 warnings, 8 errors in 294.24s (0:04:54) =
       > /nix/store/6gdwmd9kqi3niwwkw1lix9aahq5ab89k-stdenv-darwin/setup: line 1602: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/g2g6nidxpz6pgd9lsp488kk7zph1d4fa-python3.10-datashader-0.14.4.drv'.
error: builder for '/nix/store/w42z3zj4ql57dq5wbhbr9a7q9vswwy0a-python3.10-apache-beam-2.45.0.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR apache_beam/runners/portability/portable_runner_test.py::PortableRunnerTestWithExternalEnv::test_batch_pardo - RuntimeError: Failed to bind to address [::]:0; set GRPC_VERBOSITY=debug en...
       > ERROR apache_beam/runners/portability/portable_runner_test.py::PortableRunnerTestWithExternalEnv::test_batch_pardo_dofn_params - RuntimeError: Failed to bind to address [::]:0; set GRPC_VERBOSITY=debug en...
       > ERROR apache_beam/runners/portability/portable_runner_test.py::PortableRunnerTestWithExternalEnv::test_batch_pardo_fusion_break - RuntimeError: Failed to bind to address [::]:0; set GRPC_VERBOSITY=debug en...
       > ERROR apache_beam/utils/multi_process_shared_test.py::MultiProcessSharedTest::test_call - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
       > ERROR apache_beam/utils/multi_process_shared_test.py::MultiProcessSharedTest::test_connect - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
       > ERROR apache_beam/utils/multi_process_shared_test.py::MultiProcessSharedTest::test_error - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
       > ERROR apache_beam/utils/multi_process_shared_test.py::MultiProcessSharedTest::test_no_method - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
       > ERROR apache_beam/utils/multi_process_shared_test.py::MultiProcessSharedTest::test_release - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
       > = 427 failed, 4620 passed, 1014 skipped, 4424 warnings, 70 errors in 2673.27s (0:44:33) =
       > /nix/store/6gdwmd9kqi3niwwkw1lix9aahq5ab89k-stdenv-darwin/setup: line 1602: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/w42z3zj4ql57dq5wbhbr9a7q9vswwy0a-python3.10-apache-beam-2.45.0.drv'.
error: builder for '/nix/store/q4r66dz2m61dmlfjjivyjds5f8fma623-python3.10-intake-0.6.6.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR intake/catalog/tests/test_remote_integration.py::test_remote_sequence - requests.exceptions.ConnectionError: HTTPConnectionPool(host='localhost', p...
       > ERROR intake/catalog/tests/test_remote_integration.py::test_getitem_and_getattr - requests.exceptions.ConnectionError: HTTPConnectionPool(host='localhost', p...
       > ERROR intake/catalog/tests/test_remote_integration.py::test_search - requests.exceptions.ConnectionError: HTTPConnectionPool(host='localhost', p...
       > ERROR intake/catalog/tests/test_remote_integration.py::test_access_subcatalog - requests.exceptions.ConnectionError: HTTPConnectionPool(host='localhost', p...
       > ERROR intake/catalog/tests/test_remote_integration.py::test_len - requests.exceptions.ConnectionError: HTTPConnectionPool(host='localhost', p...
       > ERROR intake/catalog/tests/test_remote_integration.py::test_datetime - requests.exceptions.ConnectionError: HTTPConnectionPool(host='localhost', p...
       > ERROR intake/cli/server/tests/test_server.py::test_port_flag - PermissionError: [Errno 1] Operation not permitted
       > ERROR intake/cli/server/tests/test_server.py::test_address_flag - PermissionError: [Errno 1] Operation not permitted
       > = 11 failed, 341 passed, 19 skipped, 38 deselected, 2 warnings, 29 errors in 518.68s (0:08:38) =
       > /nix/store/6gdwmd9kqi3niwwkw1lix9aahq5ab89k-stdenv-darwin/setup: line 1602: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/q4r66dz2m61dmlfjjivyjds5f8fma623-python3.10-intake-0.6.6.drv'.
error: builder for '/nix/store/1smifr8cxfn45h7cza0y9c87c3zhkdfl-python3.10-devito-4.8.0.drv' failed with exit code 2;
       last 10 log lines:
       > =========================== short test summary info ============================
       > FAILED tests/test_caching.py::TestCaching::test_special_symbols - ValueError: not enough values to unpack (expected 3, got 2)
       > FAILED tests/test_dle.py::TestNestedParallelism::test_nested_cache_blocking_structure_subdims[2] - IndexError: tuple index out of range
       > FAILED tests/test_dle.py::TestNestedParallelism::test_basic - ValueError: Unrecognized argument nthreads_nested=2
       > FAILED tests/test_dle.py::TestNestedParallelism::test_collapsing - IndexError: tuple index out of range
       > FAILED tests/test_dle.py::TestNestedParallelism::test_multiple_subnests_v0 - IndexError: tuple index out of range
       > !!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 5 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
       > !!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 5 failures !!!!!!!!!!!!!
       > ==== 5 failed, 670 passed, 1 skipped, 239843 warnings in 609.98s (0:10:09) =====
       > /nix/store/6gdwmd9kqi3niwwkw1lix9aahq5ab89k-stdenv-darwin/setup: line 1602: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/1smifr8cxfn45h7cza0y9c87c3zhkdfl-python3.10-devito-4.8.0.drv'.
error: builder for '/nix/store/1pphv6vsi8d7mcdjlvhjicbr12dpnbqk-python3.11-datafusion-0.7.0.drv' failed with exit code 1;
       last 10 log lines:
       >
       >
       >
       > error: aborting due to previous error
       >
       >
       > error: could not compile `datafusion-python` due to 2 previous errors
       > 💥 maturin failed
       >   Caused by: Failed to build a native library through cargo
       >   Caused by: Cargo build finished with "exit status: 101": `"cargo" "rustc" "--jobs" "8" "--release" "--target" "x86_64-apple-darwin" "--manifest-path" "/private/tmp/nix-build-python3.11-datafusion-0.7.0.drv-0/datafusion-0.7.0/Cargo.toml" "--message-format" "json" "--frozen" "--lib" "--crate-type" "cdylib" "--" "-C" "link-arg=-undefined" "-C" "link-arg=dynamic_lookup" "-C" "link-args=-Wl,-install_name,@rpath/datafusion_python.abi3.so" "-C" "link-arg=-s"`
       For full logs, run 'nix log /nix/store/1pphv6vsi8d7mcdjlvhjicbr12dpnbqk-python3.11-datafusion-0.7.0.drv'.
error: 2 dependencies of derivation '/nix/store/0hdzsl2hlwlpcvf2mkprnvg8kyw0nipm-python3.11-ibis-framework-4.1.0.drv' failed to build
error: builder for '/nix/store/hiabp1b8lfv12chsva3sp3za9w0k2w6j-python3.10-datafusion-0.7.0.drv' failed with exit code 1;
       last 10 log lines:
       >
       >
       >
       > error: aborting due to previous error
       >
       >
       > error: could not compile `datafusion-python` due to 2 previous errors
       > 💥 maturin failed
       >   Caused by: Failed to build a native library through cargo
       >   Caused by: Cargo build finished with "exit status: 101": `"cargo" "rustc" "--jobs" "8" "--release" "--target" "x86_64-apple-darwin" "--manifest-path" "/private/tmp/nix-build-python3.10-datafusion-0.7.0.drv-0/datafusion-0.7.0/Cargo.toml" "--message-format" "json" "--frozen" "--lib" "--crate-type" "cdylib" "--" "-C" "link-arg=-undefined" "-C" "link-arg=dynamic_lookup" "-C" "link-args=-Wl,-install_name,@rpath/datafusion_python.abi3.so" "-C" "link-arg=-s"`
       For full logs, run 'nix log /nix/store/hiabp1b8lfv12chsva3sp3za9w0k2w6j-python3.10-datafusion-0.7.0.drv'.
error: 2 dependencies of derivation '/nix/store/xm550jby851wldz4yjinjwl720ylh4f6-python3.10-ibis-framework-4.1.0.drv' failed to build
error: builder for '/nix/store/6pfcy1y0r9vvpdwwk2zayp3fhbk78sil-python3.10-runway-python-0.6.1.drv' failed with exit code 1;
       last 10 log lines:
       > tests/test_model.py: 64 warnings
       >   /nix/store/c7g6g4nrs974qkii0l201yg4qpc4l1qs-python3.10-flask-2.2.3/lib/python3.10/site-packages/flask/json/provider.py:207: DeprecationWarning: The 'JSON_AS_ASCII' config key is deprecated and will be removed in Flask 2.3. Set 'app.json.ensure_ascii' instead.
       >     warnings.warn(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_data_types.py::test_number_deserialize_numpy_scalar - AttributeError: module 'numpy' has no attribute 'float'.
       > FAILED tests/test_data_types.py::test_number_serialize_numpy_scalar - AttributeError: module 'numpy' has no attribute 'float'.
       > ========== 2 failed, 134 passed, 13 deselected, 66 warnings in 3.57s ===========
       > /nix/store/6gdwmd9kqi3niwwkw1lix9aahq5ab89k-stdenv-darwin/setup: line 1602: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/6pfcy1y0r9vvpdwwk2zayp3fhbk78sil-python3.10-runway-python-0.6.1.drv'.
error: builder for '/nix/store/1bwrgwzizfwj2vqvw7h9bwda64dfnp9z-python3.10-sfepy-2022.3.drv' failed with exit code 1;
       last 10 log lines:
       > wrapping `/nix/store/d3lkcqrw85z0m25jfvhxlnabhqxrwrq5-python3.10-sfepy-2022.3/bin/sfepy-mesh'...
       > Rewriting #!/nix/store/a4ivjgjcdk0l4yzylhc1q7acm7abdz6x-python3-3.10.10/bin/python3.10 to #!/nix/store/a4ivjgjcdk0l4yzylhc1q7acm7abdz6x-python3-3.10.10
       > wrapping `/nix/store/d3lkcqrw85z0m25jfvhxlnabhqxrwrq5-python3.10-sfepy-2022.3/bin/sfepy-run'...
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > running install tests
       > ============================= test session starts ==============================
       > platform darwin -- Python 3.10.10, pytest-7.2.1, pluggy-1.0.0
       > rootdir: /nix/store/d3lkcqrw85z0m25jfvhxlnabhqxrwrq5-python3.10-sfepy-2022.3/lib/python3.10/site-packages/sfepy
       > collecting ...
       For full logs, run 'nix log /nix/store/1bwrgwzizfwj2vqvw7h9bwda64dfnp9z-python3.10-sfepy-2022.3.drv'.
error: builder for '/nix/store/9ix5byimi4s5wvfw86d0qj1f675xr3f5-python3.10-glymur-0.9.3.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR tests/test_jp2k.py::TestReadArea::test_NR_DEC_p1_04_j2k_55_decode - AttributeError: module 'numpy' has no attribute 'int'.
       > ERROR tests/test_jp2k.py::TestReadArea::test_NR_DEC_p1_04_j2k_56_decode - AttributeError: module 'numpy' has no attribute 'int'.
       > ERROR tests/test_jp2k.py::TestReadArea::test_NR_DEC_p1_06_j2k_70_decode - AttributeError: module 'numpy' has no attribute 'int'.
       > ERROR tests/test_jp2k.py::TestReadArea::test_NR_DEC_p1_06_j2k_71_decode - AttributeError: module 'numpy' has no attribute 'int'.
       > ERROR tests/test_jp2k.py::TestReadArea::test_NR_DEC_p1_06_j2k_72_decode - AttributeError: module 'numpy' has no attribute 'int'.
       > ERROR tests/test_jp2k.py::TestReadArea::test_NR_DEC_p1_06_j2k_73_decode - AttributeError: module 'numpy' has no attribute 'int'.
       > ERROR tests/test_jp2k.py::TestReadArea::test_NR_DEC_p1_06_j2k_74_decode - AttributeError: module 'numpy' has no attribute 'int'.
       > ERROR tests/test_jp2k.py::TestReadArea::test_NR_DEC_p1_06_j2k_75_decode - AttributeError: module 'numpy' has no attribute 'int'.
       > ======= 9 failed, 388 passed, 1 skipped, 2 warnings, 54 errors in 59.81s =======
       > /nix/store/6gdwmd9kqi3niwwkw1lix9aahq5ab89k-stdenv-darwin/setup: line 1602: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/9ix5byimi4s5wvfw86d0qj1f675xr3f5-python3.10-glymur-0.9.3.drv'.
error: 14 dependencies of derivation '/nix/store/sip5q3r8iwjyc3x1bnli3pajqgxqk7c4-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1fb9l1wxrb3lwdza97laf7qicb6dkm9z-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/224466

27 packages marked as broken and skipped:
databricks-sql-cli intensity-normalization khoj napari ome_zarr python310Packages.bsuite python310Packages.dalle-mini python310Packages.dask-image python310Packages.dask-jobqueue python310Packages.dask-yarn python310Packages.databricks-sql-connector python310Packages.dm-sonnet python310Packages.intensity-normalization python310Packages.napari python310Packages.ome-zarr python310Packages.pims python310Packages.pywick python310Packages.qiskit python310Packages.qiskit-machine-learning python310Packages.rl-coach python310Packages.rlax python310Packages.spectral-cube python310Packages.streamz python310Packages.stytra python310Packages.tensorflow-datasets python310Packages.vqgan-jax python311Packages.databricks-sql-connector

14 packages failed to build:
parquet-tools python310Packages.apache-beam python310Packages.dask-awkward python310Packages.datafusion python310Packages.datashader python310Packages.devito python310Packages.glymur python310Packages.ibis-framework python310Packages.intake python310Packages.runway-python python310Packages.sfepy python311Packages.apache-beam python311Packages.datafusion python311Packages.ibis-framework

60 packages built:
easyocr openai-full openai-whisper python310Packages.aplpy python310Packages.autofaiss python310Packages.awswrangler python310Packages.batchgenerators python310Packages.casa-formats-io python310Packages.clifford python310Packages.dask python310Packages.dask-gateway python310Packages.dask-glm python310Packages.dask-ml python310Packages.dask-mpi python310Packages.datasets python310Packages.db-dtypes python310Packages.distributed python310Packages.dremel3dpy python310Packages.embedding-reader python310Packages.env-canada python310Packages.evaluate python310Packages.google-cloud-bigquery python310Packages.handout python310Packages.image-match python310Packages.imagecorruptions python310Packages.imageio python310Packages.intake-parquet python310Packages.moviepy python310Packages.napari-console python310Packages.napari-svg python310Packages.pandas-stubs python310Packages.psd-tools python310Packages.pyarrow python310Packages.pyfftw python310Packages.pyvista python310Packages.recordlinkage python310Packages.scikitimage python310Packages.sentence-transformers python310Packages.slicedimage python310Packages.spacy-transformers python310Packages.sparse python310Packages.stanza python310Packages.stumpy python310Packages.test-tube python310Packages.tifffile python310Packages.tokenizers python310Packages.transformers python311Packages.autofaiss python311Packages.awswrangler python311Packages.datasets python311Packages.db-dtypes python311Packages.embedding-reader python311Packages.evaluate python311Packages.google-cloud-bigquery python311Packages.pyarrow python311Packages.recordlinkage python311Packages.tokenizers python311Packages.transformers streamlit visidata

error: build log of '/nix/store/xm550jby851wldz4yjinjwl720ylh4f6-python3.10-ibis-framework-4.1.0.drv!*' is not available
error: build log of '/nix/store/g71lc87s90md6rx969hqm6wj5dpbv3gf-python3.10-ibis-framework-4.1.0' is not available
error: build log of '/nix/store/0hdzsl2hlwlpcvf2mkprnvg8kyw0nipm-python3.11-ibis-framework-4.1.0.drv!*' is not available
error: build log of '/nix/store/qxiicnwiprlc57q1zyjn02r46fvss6in-python3.11-ibis-framework-4.1.0' is not available
$ /nix/store/z0qxmayxwyd5njpqrgxqahnbhp8rm5n6-nix-2.13.3/bin/nix-shell /Users/smancill/.cache/nixpkgs-review/pr-224466/shell.nix
this derivation will be built:
  /nix/store/j9igsrkqcgyh5654kzj3k0fhnfc788v0-env.drv
this path will be fetched (1.05 MiB download, 6.52 MiB unpacked):
  /nix/store/2r4dx17cjxcrhvxfph0j0q02ar9jpva6-bash-interactive-5.2-p15
copying path '/nix/store/2r4dx17cjxcrhvxfph0j0q02ar9jpva6-bash-interactive-5.2-p15' from 'https://cache.nixos.org'...
building '/nix/store/j9igsrkqcgyh5654kzj3k0fhnfc788v0-env.drv'...
warning: collision between `/nix/store/fa1i4h00kaci7vaccb2vwhxipwyv2fka-python3.10-embedding-reader-1.5.0/README.md' and `/nix/store/wsip65fzvbgrlnxq3cyivr8pl1rqj19f-python3.10-autofaiss-2.15.5/README.md'
warning: collision between `/nix/store/hxcadrspq3gind2ax7g82v30vzn9hm18-python3.11-autofaiss-2.15.5/requirements.txt' and `/nix/store/wsip65fzvbgrlnxq3cyivr8pl1rqj19f-python3.10-autofaiss-2.15.5/requirements.txt'
warning: collision between `/nix/store/hxcadrspq3gind2ax7g82v30vzn9hm18-python3.11-autofaiss-2.15.5/bin/.autofaiss-wrapped' and `/nix/store/wsip65fzvbgrlnxq3cyivr8pl1rqj19f-python3.10-autofaiss-2.15.5/bin/.autofaiss-wrapped'
warning: collision between `/nix/store/hxcadrspq3gind2ax7g82v30vzn9hm18-python3.11-autofaiss-2.15.5/bin/autofaiss' and `/nix/store/wsip65fzvbgrlnxq3cyivr8pl1rqj19f-python3.10-autofaiss-2.15.5/bin/autofaiss'
warning: collision between `/nix/store/hxcadrspq3gind2ax7g82v30vzn9hm18-python3.11-autofaiss-2.15.5/README.md' and `/nix/store/wsip65fzvbgrlnxq3cyivr8pl1rqj19f-python3.10-autofaiss-2.15.5/README.md'
warning: collision between `/nix/store/x8ml71lf0i9pf8hny7xfdd30y214jv03-python3.11-datasets-2.11.0/bin/datasets-cli' and `/nix/store/kqm146v9iml2krgbk4b45d0aqhyra86i-python3.10-datasets-2.11.0/bin/datasets-cli'
warning: collision between `/nix/store/x8ml71lf0i9pf8hny7xfdd30y214jv03-python3.11-datasets-2.11.0/bin/.datasets-cli-wrapped' and `/nix/store/kqm146v9iml2krgbk4b45d0aqhyra86i-python3.10-datasets-2.11.0/bin/.datasets-cli-wrapped'
warning: collision between `/nix/store/9n88cnbx1z26j0rk42z9nls589bj0k4v-python3.11-embedding-reader-1.5.0/README.md' and `/nix/store/wsip65fzvbgrlnxq3cyivr8pl1rqj19f-python3.10-autofaiss-2.15.5/README.md'
warning: collision between `/nix/store/dcbwfvflxzgy2h5smnnwpv8zq9mi6lw7-python3.11-evaluate-0.4.0/bin/evaluate-cli' and `/nix/store/zhlka1cdjsiyb8mg3blxsddvszirm3lp-python3.10-evaluate-0.4.0/bin/evaluate-cli'
warning: collision between `/nix/store/dcbwfvflxzgy2h5smnnwpv8zq9mi6lw7-python3.11-evaluate-0.4.0/bin/.evaluate-cli-wrapped' and `/nix/store/zhlka1cdjsiyb8mg3blxsddvszirm3lp-python3.10-evaluate-0.4.0/bin/.evaluate-cli-wrapped'
warning: collision between `/nix/store/73z8y3jmzzdv48xf3fbb8lv1wcjda0hg-python3.11-pyarrow-11.0.0/bin/.plasma_store-wrapped' and `/nix/store/rznwxr5dmkayr92zdxy6dqxldml5nghz-python3.10-pyarrow-11.0.0/bin/.plasma_store-wrapped'
warning: collision between `/nix/store/73z8y3jmzzdv48xf3fbb8lv1wcjda0hg-python3.11-pyarrow-11.0.0/bin/plasma_store' and `/nix/store/rznwxr5dmkayr92zdxy6dqxldml5nghz-python3.10-pyarrow-11.0.0/bin/plasma_store'
warning: collision between `/nix/store/9bhm1c9llhg4hgag3ah71skkc9f5ya3y-python3.11-transformers-4.26.1/bin/transformers-cli' and `/nix/store/lygqjcz6kmh3cxw2brbfqkmqmyxf1145-python3.10-transformers-4.26.1/bin/transformers-cli'
warning: collision between `/nix/store/9bhm1c9llhg4hgag3ah71skkc9f5ya3y-python3.11-transformers-4.26.1/bin/.transformers-cli-wrapped' and `/nix/store/lygqjcz6kmh3cxw2brbfqkmqmyxf1145-python3.10-transformers-4.26.1/bin/.transformers-cli-wrapped'
created 184 symlinks in user environment
```
