From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] arrow-cpp: 8.0.0 -> 9.0.0
Date: Fri, 05 Aug 2022 05:07:31 +0000
Message-ID: <185124.rc938445110@nixpkgs.nixlore.dev>
In-Reply-To: <185124.rc937730360@nixpkgs.nixlore.dev>
References: <185124@nixpkgs.nixlore.dev> <185124.rc937730360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185124#discussion_r938445110
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -83,6 +83,10 @@ buildPythonPackage rec {
>      export PYARROW_PARALLEL=$NIX_BUILD_CORES
>    '';
>  
> +  # Builds the package twice: once for build_ext and once for bdist_wheel. This
> +  # seems to be the only way to run the tests
> +  setupPyBuildFlags = [ "--inplace" ];

I messed up on the previous comment and I deleted it (not much of a Python developer really).

This patch fixes the import error for the tests:
``` diff
diff --git i/pkgs/development/python-modules/pyarrow/default.nix w/pkgs/development/python-modules/pyarrow/default.nix
index 53dde0cd0f6..eef0057d727 100644
--- i/pkgs/development/python-modules/pyarrow/default.nix
+++ w/pkgs/development/python-modules/pyarrow/default.nix
@@ -111,7 +111,9 @@ buildPythonPackage rec {
 
   preCheck = ''
     shopt -s extglob
-    rm -r pyarrow/!(tests)
+    rm -r pyarrow/!(conftest.py|tests)
+    mv pyarrow/conftest.py pyarrow/tests/parent_conftest.py
+    substituteInPlace pyarrow/tests/conftest.py --replace ..conftest .parent_conftest
   '' + lib.optionalString stdenv.isDarwin  ''
     # OSError: [Errno 24] Too many open files
     ulimit -n 1024
```
We need `pyarrow/conftest.py`, but it cannot be in that location, otherwise `pyarrow/__init__.py` would also be needed, which would make the empty `pyarrow` directory a package instead of using the installed package. So as a workaround, I move it to `pyarrow/tests/parent_conftest.py` (or any other name).

But the tests fail (darwin, sandbox enabled):
```
python3.10-pyarrow> ============================= test session starts ==============================
python3.10-pyarrow> platform darwin -- Python 3.10.5, pytest-7.1.2, pluggy-1.0.0
python3.10-pyarrow> rootdir: /private/tmp/nix-build-python3.10-pyarrow-9.0.0.drv-0/apache-arrow-9.0.0/python, configfile: setup.cfg
python3.10-pyarrow> plugins: hypothesis-6.50.1, lazy-fixture-0.6.3
python3.10-pyarrow> collected 4302 items / 13 deselected / 3 skipped / 4289 selected
python3.10-pyarrow> pyarrow/tests/test_adhoc_memory_leak.py s                                [  0%]
python3.10-pyarrow> pyarrow/tests/test_array.py ........................s................... [  1%]
python3.10-pyarrow> ........................................................................ [  2%]
python3.10-pyarrow> .....s.................................................................. [  4%]
python3.10-pyarrow> ..............ss.............                                            [  5%]
python3.10-pyarrow> pyarrow/tests/test_builder.py ....                                       [  5%]
python3.10-pyarrow> pyarrow/tests/test_cffi.py ...........                                   [  5%]
python3.10-pyarrow> pyarrow/tests/test_compute.py .......................................... [  6%]
python3.10-pyarrow> ........................................................................ [  8%]
python3.10-pyarrow> ........................................................................ [  9%]
python3.10-pyarrow> .........................................                                [ 10%]
python3.10-pyarrow> pyarrow/tests/test_convert_builtin.py .................................. [ 11%]
python3.10-pyarrow> ........................................................................ [ 13%]
python3.10-pyarrow> ........................................................................ [ 14%]
python3.10-pyarrow> .................................x...................................... [ 16%]
python3.10-pyarrow> ................................................x....................... [ 18%]
python3.10-pyarrow> ssssss.................................................................. [ 19%]
python3.10-pyarrow> ......................................sssssssss                          [ 21%]
python3.10-pyarrow> pyarrow/tests/test_csv.py .............................................. [ 22%]
python3.10-pyarrow> ..................................................................s...   [ 23%]
python3.10-pyarrow> pyarrow/tests/test_cython.py ..                                          [ 23%]
python3.10-pyarrow> pyarrow/tests/test_dataset.py .......................................... [ 24%]
python3.10-pyarrow> ........................................................................ [ 26%]
python3.10-pyarrow> ............................................EEEE....................ssss [ 28%]
python3.10-pyarrow> ...s...s............................................................EE.. [ 29%]
python3.10-pyarrow> ....                                                                     [ 29%]
python3.10-pyarrow> pyarrow/tests/test_exec_plan.py ........................................ [ 30%]
python3.10-pyarrow>                                                                          [ 30%]
python3.10-pyarrow> pyarrow/tests/test_extension_type.py ................................... [ 31%]
python3.10-pyarrow> ......                                                                   [ 31%]
python3.10-pyarrow> pyarrow/tests/test_feather.py .............................ss........... [ 32%]
python3.10-pyarrow> .....................ss....x........s.....s.                             [ 33%]
python3.10-pyarrow> pyarrow/tests/test_filesystem.py .....                                   [ 33%]
python3.10-pyarrow> pyarrow/tests/test_flight.py .FFsFFFFFFFFFFFF.sFFFFFsFFFFFFFFF..sFFFFFFF [ 34%]
python3.10-pyarrow> ss.FFFFFFFFFFFFFFsF                                                      [ 35%]
python3.10-pyarrow> pyarrow/tests/test_fs.py E.......Essx.x..E...Essx.x..E....Ess.....E...Es [ 36%]
python3.10-pyarrow> s.....E...Ess.....E...Ess.....E...Ess.....E...Ess.....E...Ess.....E....E [ 38%]
python3.10-pyarrow> ss.....E...Ess.....E...Ess.....E...Ess.....E............EEEEssssssss.... [ 39%]
python3.10-pyarrow> ................EEEE...Ess.....E...Ess.....E............EEEEssssssss.... [ 41%]
python3.10-pyarrow> ................EEEE............EEEEssssssss....................EEEE...E [ 43%]
python3.10-pyarrow> ss.....E....s.s...............Es...........E.                            [ 44%]
python3.10-pyarrow> pyarrow/tests/test_gandiva.py ssssssssssss                               [ 44%]
python3.10-pyarrow> pyarrow/tests/test_gdb.py ssssssssssssssssssssssss                       [ 45%]
python3.10-pyarrow> pyarrow/tests/test_hdfs.py ssssssssssssssssssssssss                      [ 45%]
python3.10-pyarrow> pyarrow/tests/test_io.py ........s...........................s.....s.... [ 46%]
python3.10-pyarrow> ...........s...s..................s....s......s....xs................... [ 48%]
python3.10-pyarrow> .............                                                            [ 48%]
python3.10-pyarrow> pyarrow/tests/test_ipc.py .............................................. [ 49%]
python3.10-pyarrow> ............                                                             [ 50%]
python3.10-pyarrow> pyarrow/tests/test_json.py ..........................                    [ 50%]
python3.10-pyarrow> pyarrow/tests/test_memory.py ........................                    [ 51%]
python3.10-pyarrow> pyarrow/tests/test_misc.py .s........................................... [ 52%]
python3.10-pyarrow> ....................................................                     [ 53%]
python3.10-pyarrow> pyarrow/tests/test_orc.py sssssssssssss                                  [ 53%]
python3.10-pyarrow> pyarrow/tests/test_pandas.py ........................................... [ 54%]
python3.10-pyarrow> ....................................s............................sss.... [ 56%]
python3.10-pyarrow> .................................................s.........s............ [ 58%]
python3.10-pyarrow> ................................s....................................... [ 59%]
python3.10-pyarrow> ..............................................                           [ 60%]
python3.10-pyarrow> pyarrow/tests/test_plasma.py sssssssssssssssssssssssssssssssss           [ 61%]
python3.10-pyarrow> pyarrow/tests/test_plasma_tf_op.py s                                     [ 61%]
python3.10-pyarrow> pyarrow/tests/test_scalars.py .......................................... [ 62%]
python3.10-pyarrow> ....s....s....................                                           [ 63%]
python3.10-pyarrow> pyarrow/tests/test_schema.py ................................            [ 64%]
python3.10-pyarrow> pyarrow/tests/test_serialization.py ...........ss....................... [ 64%]
python3.10-pyarrow> ........................................................................ [ 66%]
python3.10-pyarrow> ........................................................................ [ 68%]
python3.10-pyarrow> ..............s......................................................... [ 69%]
python3.10-pyarrow> ........................................................................ [ 71%]
python3.10-pyarrow> ........................................................................ [ 73%]
python3.10-pyarrow> ........................................................................ [ 74%]
python3.10-pyarrow> ........................................................................ [ 76%]
python3.10-pyarrow> ........................................................................ [ 78%]
python3.10-pyarrow> ........................................................................ [ 80%]
python3.10-pyarrow> ............................................s..............              [ 81%]
python3.10-pyarrow> pyarrow/tests/test_serialization_deprecated.py ..                        [ 81%]
python3.10-pyarrow> pyarrow/tests/test_sparse_tensor.py .................................... [ 82%]
python3.10-pyarrow> ........................................................................ [ 83%]
python3.10-pyarrow> ..............................................sssssssssss                [ 85%]
python3.10-pyarrow> pyarrow/tests/test_strategies.py ssssssss                                [ 85%]
python3.10-pyarrow> pyarrow/tests/test_substrait.py sss                                      [ 85%]
python3.10-pyarrow> pyarrow/tests/test_table.py .......................s.................... [ 86%]
python3.10-pyarrow> .................................................................        [ 88%]
python3.10-pyarrow> pyarrow/tests/test_tensor.py .....................                       [ 88%]
python3.10-pyarrow> pyarrow/tests/test_types.py ....................s....................... [ 89%]
python3.10-pyarrow> ..............................ss                                         [ 90%]
python3.10-pyarrow> pyarrow/tests/test_udf.py .................                              [ 90%]
python3.10-pyarrow> pyarrow/tests/test_util.py s                                             [ 90%]
python3.10-pyarrow> pyarrow/tests/parquet/test_basic.py .................s.................. [ 91%]
python3.10-pyarrow> ......................s......................................            [ 93%]
python3.10-pyarrow> pyarrow/tests/parquet/test_compliant_nested_type.py ........             [ 93%]
python3.10-pyarrow> pyarrow/tests/parquet/test_data_types.py ..............X................ [ 93%]
python3.10-pyarrow> .sssssss.ss                                                              [ 94%]
python3.10-pyarrow> pyarrow/tests/parquet/test_dataset.py ....x..........xx.......x...x.EEEE [ 94%]
python3.10-pyarrow> ..EEEE..........................x.x...........EEEEEE.s.................  [ 96%]
python3.10-pyarrow> pyarrow/tests/parquet/test_datetime.py ...................               [ 97%]
python3.10-pyarrow> pyarrow/tests/parquet/test_encryption.py ssssssssssssssss                [ 97%]
python3.10-pyarrow> pyarrow/tests/parquet/test_metadata.py .........................s.       [ 98%]
python3.10-pyarrow> pyarrow/tests/parquet/test_pandas.py .......s........................... [ 98%]
python3.10-pyarrow> ..............                                                           [ 99%]
python3.10-pyarrow> pyarrow/tests/parquet/test_parquet_file.py ..............                [ 99%]
python3.10-pyarrow> pyarrow/tests/parquet/test_parquet_writer.py .............EEE...         [100%]

...

python3.10-pyarrow> =========================== short test summary info ============================
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_flight_server_location_argument - P...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_server_exit_reraises_exception - py...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_flight_list_flights - pyarrow.lib.A...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_flight_client_close - pyarrow.lib.A...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_flight_do_get_ints - pyarrow.lib.Ar...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_do_get_ints_pandas - pyarrow.lib.Ar...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_flight_do_get_dicts - pyarrow.lib.A...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_flight_do_get_ticket - pyarrow.lib....
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_flight_get_info - pyarrow.lib.Arrow...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_flight_get_schema - pyarrow.lib.Arr...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_list_actions - pyarrow.lib.ArrowExc...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_do_action_result_convenience - pyar...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_nicer_server_exceptions - pyarrow.l...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_get_port - pyarrow.lib.ArrowExcepti...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_flight_generator_stream - pyarrow.l...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_flight_invalid_generator_stream - p...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_timeout_fires - pyarrow.lib.ArrowEx...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_timeout_passes - pyarrow.lib.ArrowE...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_read_options - pyarrow.lib.ArrowExc...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_http_basic_auth - pyarrow.lib.Arrow...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_http_basic_auth_invalid_password - ...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_token_auth - pyarrow.lib.ArrowExcep...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_token_auth_invalid - pyarrow.lib.Ar...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_authenticate_basic_token - pyarrow....
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_authenticate_basic_token_invalid_password
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_authenticate_basic_token_and_action
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_authenticate_basic_token_with_client_middleware
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_arbitrary_headers_in_flight_call_options
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_tls_do_get - pyarrow.lib.ArrowExcep...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_tls_disable_server_verification - p...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_tls_override_hostname - pyarrow.lib...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_flight_do_get_metadata - pyarrow.li...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_flight_do_get_metadata_v4 - pyarrow...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_flight_do_put_metadata - pyarrow.li...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_flight_do_put_limit - pyarrow.lib.A...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_do_put_independent_read_write - pya...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_server_middleware_same_thread - pya...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_middleware_reject - pyarrow.lib.Arr...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_middleware_mapping - pyarrow.lib.Ar...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_extra_info - pyarrow.lib.ArrowExcep...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_mtls - pyarrow.lib.ArrowException: ...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_doexchange_get - pyarrow.lib.ArrowE...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_doexchange_put - pyarrow.lib.ArrowE...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_doexchange_echo - pyarrow.lib.Arrow...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_doexchange_echo_v4 - pyarrow.lib.Ar...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_doexchange_transform - pyarrow.lib....
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_middleware_multi_header - pyarrow.l...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_generic_options - pyarrow.lib.Arrow...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_interrupt - pyarrow.lib.ArrowExcept...
python3.10-pyarrow> FAILED pyarrow/tests/test_flight.py::test_interpreter_shutdown - subprocess.C...
python3.10-pyarrow> ERROR pyarrow/tests/test_dataset.py::test_open_dataset_from_uri_s3[threaded]
python3.10-pyarrow> ERROR pyarrow/tests/test_dataset.py::test_open_dataset_from_uri_s3[serial] - ...
python3.10-pyarrow> ERROR pyarrow/tests/test_dataset.py::test_open_dataset_from_uri_s3_fsspec - P...
python3.10-pyarrow> ERROR pyarrow/tests/test_dataset.py::test_open_dataset_from_s3_with_filesystem_uri
python3.10-pyarrow> ERROR pyarrow/tests/test_dataset.py::test_write_dataset_s3 - PermissionError:...
python3.10-pyarrow> ERROR pyarrow/tests/test_dataset.py::test_write_dataset_s3_put_only - Permiss...
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_s3fs_limited_permissions_create_bucket
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_filesystem_pickling[S3FileSystem] - Perm...
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_filesystem_pickling[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_filesystem_is_functional_after_pickling[S3FileSystem]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_filesystem_is_functional_after_pickling[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_normalize_path[S3FileSystem] - Permissio...
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_normalize_path[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_non_path_like_input_raises[S3FileSystem]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_non_path_like_input_raises[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_get_file_info[S3FileSystem] - Permission...
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_get_file_info[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_get_file_info_with_selector[S3FileSystem]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_get_file_info_with_selector[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_create_dir[S3FileSystem] - PermissionErr...
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_create_dir[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_delete_dir[S3FileSystem] - PermissionErr...
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_delete_dir[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_delete_dir_contents[S3FileSystem] - Perm...
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_delete_dir_contents[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_copy_file[S3FileSystem] - PermissionErro...
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_copy_file[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_move_directory[S3FileSystem] - Permissio...
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_move_directory[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_move_file[S3FileSystem] - PermissionErro...
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_move_file[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_delete_file[S3FileSystem] - PermissionEr...
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_delete_file[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_input_stream[S3FileSystem-None-None-identity]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_input_stream[S3FileSystem-None-64-identity]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_input_stream[S3FileSystem-gzip-None-compress]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_input_stream[S3FileSystem-gzip-256-compress]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_input_stream[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))-None-None-identity]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_input_stream[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))-None-64-identity]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_input_stream[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))-gzip-None-compress]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_input_stream[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))-gzip-256-compress]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_input_file[S3FileSystem] - Permissi...
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_input_file[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_input_stream_not_found[S3FileSystem]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_input_stream_not_found[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_output_stream[S3FileSystem-None-None-identity]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_output_stream[S3FileSystem-None-64-identity]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_output_stream[S3FileSystem-gzip-None-decompress]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_output_stream[S3FileSystem-gzip-256-decompress]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_output_stream[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))-None-None-identity]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_output_stream[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))-None-64-identity]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_output_stream[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))-gzip-None-decompress]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_output_stream[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))-gzip-256-decompress]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_append_stream[S3FileSystem-None-None-identity-identity]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_append_stream[S3FileSystem-None-64-identity-identity]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_append_stream[S3FileSystem-gzip-None-compress-decompress]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_append_stream[S3FileSystem-gzip-256-compress-decompress]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_append_stream[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))-None-None-identity-identity]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_append_stream[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))-None-64-identity-identity]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_append_stream[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))-gzip-None-compress-decompress]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_append_stream[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))-gzip-256-compress-decompress]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_output_stream_metadata[S3FileSystem]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_open_output_stream_metadata[PyFileSystem(FSSpecHandler(s3fs.S3FileSystem()))]
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_filesystem_from_uri_s3 - PermissionError...
python3.10-pyarrow> ERROR pyarrow/tests/test_fs.py::test_copy_files - PermissionError: [Errno 1] ...
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_dataset.py::test_read_s3fs[True] - Permissio...
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_dataset.py::test_read_s3fs[False] - Permissi...
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_dataset.py::test_read_directory_s3fs[True]
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_dataset.py::test_read_directory_s3fs[False]
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_dataset.py::test_read_partitioned_directory_s3fs_wrapper[True]
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_dataset.py::test_read_partitioned_directory_s3fs_wrapper[False]
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_dataset.py::test_read_partitioned_directory_s3fs[True]
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_dataset.py::test_read_partitioned_directory_s3fs[False]
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_dataset.py::test_write_to_dataset_pathlib_nonlocal[True]
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_dataset.py::test_write_to_dataset_pathlib_nonlocal[False]
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_dataset.py::test_write_to_dataset_with_partitions_s3fs[True]
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_dataset.py::test_write_to_dataset_with_partitions_s3fs[False]
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_dataset.py::test_write_to_dataset_no_partitions_s3fs[True]
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_dataset.py::test_write_to_dataset_no_partitions_s3fs[False]
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_parquet_writer.py::test_parquet_writer_filesystem_s3
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_parquet_writer.py::test_parquet_writer_filesystem_s3_uri
python3.10-pyarrow> ERROR pyarrow/tests/parquet/test_parquet_writer.py::test_parquet_writer_filesystem_s3fs
python3.10-pyarrow> = 50 failed, 3855 passed, 289 skipped, 13 deselected, 15 xfailed, 1 xpassed, 15 warnings, 82 errors in 122.09s (0:02:02) =

```
