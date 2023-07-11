From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pydevd: fix darwin
Date: Tue, 11 Jul 2023 14:56:29 +0000
Message-ID: <242240.rc1259867043@nixpkgs.nixlore.dev>
In-Reply-To: <242240.rc1259817113@nixpkgs.nixlore.dev>
References: <242240@nixpkgs.nixlore.dev> <242240.rc1259817113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242240#discussion_r1259867043
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydevd/default.nix b/pkgs/development/python-modules/pydevd/default.nix
> @@ -48,6 +49,9 @@ buildPythonPackage rec {
>      # AssertionError pydevd_tracing.set_trace_to_threads(tracing_func) == 0
>      "test_tracing_other_threads"
>      "test_tracing_basic"
> +  ] ++ lib.optionals stdenv.isDarwin [

no worries at all! Thank you for coming by!

I couldn't make sense of the failure, here are the logs.
```
 tests_python/test_collect_bytecode_info.py::test_collect_try_except_info_return_on_except PASSED [
pydevd> tests_python/test_collect_bytecode_info.py::test_collect_try_except_info_with PASSED [ 12%]
pydevd> tests_python/test_collect_bytecode_info.py::test_collect_try_except_info_in_single_line_1 PASSED [
pydevd> tests_python/test_collect_bytecode_info.py::test_collect_try_except_info_in_single_line_2 PASSED [
pydevd> tests_python/test_collect_bytecode_info.py::test_collect_try_except_info_multiple_except PASSED [
pydevd> tests_python/test_collect_bytecode_info.py::test_collect_try_except_info_async_for PASSED [ 12%]
pydevd> tests_python/test_collect_bytecode_info.py::test_collect_return_info PASSED [ 12%]
pydevd> tests_python/test_collect_bytecode_info.py::test_simple_code_to_bytecode_repr PASSED [ 13%]
pydevd> tests_python/test_collect_bytecode_info.py::test_simple_code_to_bytecode_repr_many PASSED [ 13%]
pydevd> tests_python/test_collect_bytecode_info.py::test_simple_code_to_bytecode_repr2 PASSED [ 13%]
pydevd> tests_python/test_collect_bytecode_info.py::test_simple_code_to_bytecode_repr_simple_method_calls
PASSED [ 13%]
pydevd> tests_python/test_collect_bytecode_info.py::test_simple_code_to_bytecode_repr_assign PASSED [ 13%]
pydevd> tests_python/test_collect_bytecode_info.py::test_simple_code_to_bytecode_repr_tuple PASSED [ 13%]
pydevd> tests_python/test_collect_bytecode_info.py::test_build_tuple PASSED      [ 13%]
pydevd> tests_python/test_collect_bytecode_info.py::test_simple_code_to_bytecode_repr_return_tuple PASSED
[ 13%]
pydevd> tests_python/test_collect_bytecode_info.py::test_simple_code_to_bytecode_repr_return_tuple_with_ca
ll PASSED [ 14%]
pydevd> tests_python/test_collect_bytecode_info.py::test_simple_code_to_bytecode_repr_attr PASSED [ 14%]
pydevd> tests_python/test_collect_bytecode_info.py::test_simple_code_to_bytecode_cls_method PASSED [ 14%]
pydevd> tests_python/test_collect_bytecode_info.py::test_simple_code_to_bytecode_repr_unicode PASSED [ 14%
pydevd> tests_python/test_console.py::test_console_simple PASSED                 [ 14%]
pydevd> tests_python/test_console.py::test_console_debugger_connected PASSED     [ 14%]
pydevd> tests_python/test_convert_utilities.py::test_get_path_with_real_case_windows_unc_path SKIPPED (Win
dows-only test.) [ 14%]
pydevd> tests_python/test_convert_utilities.py::test_get_path_with_real_case_windows_slashes_drive SKIPPED
 (Windows-only test.) [ 14%]
pydevd> tests_python/test_convert_utilities.py::test_get_path_with_real_case_mac_os PASSED [ 15%]
pydevd> tests_python/test_convert_utilities.py::test_double_slash_mac PASSED     [ 15%]
pydevd> tests_python/test_convert_utilities.py::test_convert_utilities PASSED    [ 15%]
pydevd> tests_python/test_convert_utilities.py::test_source_reference PASSED     [ 15%]
pydevd> tests_python/test_convert_utilities.py::test_translate_only_drive SKIPPED (Windows-only test.) [ 1
5%]
pydevd> tests_python/test_convert_utilities.py::test_relative_paths PASSED       [ 15%]
pydevd> tests_python/test_convert_utilities.py::test_zip_paths PASSED            [ 15%]
pydevd> tests_python/test_convert_utilities.py::test_source_mapping PASSED       [ 15%]
pydevd> tests_python/test_convert_utilities.py::test_mapping_conflict_to_client PASSED [ 16%]
pydevd> tests_python/test_convert_utilities.py::test_mapping_conflict_to_server PASSED [ 16%]
pydevd> tests_python/test_debugger.py::test_case_referrers PASSED                [ 16%]
pydevd> tests_python/test_debugger.py::test_case_2 PASSED                        [ 16%]
pydevd> tests_python/test_debugger.py::test_case_breakpoint_condition_exc[skip_suspend_on_breakpoint_excep
tion0-skip_print_breakpoint_exception0] PASSED [ 16%]
pydevd> tests_python/test_debugger.py::test_case_breakpoint_condition_exc[skip_suspend_on_breakpoint_excep
tion1-skip_print_breakpoint_exception1] PASSED [ 16%]
pydevd> tests_python/test_debugger.py::test_case_breakpoint_condition_exc[skip_suspend_on_breakpoint_excep
tion2-skip_print_breakpoint_exception2] PASSED [ 16%]
pydevd> tests_python/test_debugger.py::test_case_breakpoint_condition_exc[skip_suspend_on_breakpoint_excep
tion3-skip_print_breakpoint_exception3] PASSED [ 16%]
pydevd> tests_python/test_debugger.py::test_case_breakpoint_condition_exc[skip_suspend_on_breakpoint_excep
tion4-skip_print_breakpoint_exception4] PASSED [ 17%]
pydevd> tests_python/test_debugger.py::test_case_breakpoint_condition_exc[skip_suspend_on_breakpoint_excep
tion5-skip_print_breakpoint_exception5] PASSED [ 17%]
pydevd> tests_python/test_debugger.py::test_case_remove_breakpoint PASSED        [ 17%]
pydevd> tests_python/test_debugger.py::test_case_double_remove_breakpoint PASSED [ 17%]
pydevd> tests_python/test_debugger.py::test_case_3 PASSED                        [ 17%]
pydevd> tests_python/test_debugger.py::test_case_suspend_thread PASSED           [ 17%]
pydevd> tests_python/test_debugger.py::test_case_suspend_all_thread PASSED       [ 17%]
pydevd> tests_python/test_debugger.py::test_case_5 PASSED                        [ 17%]
pydevd> tests_python/test_debugger.py::test_case_6 PASSED                        [ 18%]
pydevd> tests_python/test_debugger.py::test_case_7 PASSED                        [ 18%]
pydevd> tests_python/test_debugger.py::test_case_8 PASSED                        [ 18%]
pydevd> tests_python/test_debugger.py::test_case_9 PASSED                        [ 18%]
pydevd> tests_python/test_debugger.py::test_case_10 PASSED                       [ 18%]
pydevd> tests_python/test_debugger.py::test_case_11 PASSED                       [ 18%]
pydevd> tests_python/test_debugger.py::test_case_12 PASSED                       [ 18%]
pydevd> tests_python/test_debugger.py::test_case_13 PASSED                       [ 18%]
pydevd> tests_python/test_debugger.py::test_case_14 PASSED                       [ 18%]
pydevd> tests_python/test_debugger.py::test_case_15 PASSED                       [ 19%]
pydevd> tests_python/test_debugger.py::test_case_16_resolve_numpy_array PASSED   [ 19%]
pydevd> tests_python/test_debugger.py::test_case_17 PASSED                       [ 19%]
pydevd> tests_python/test_debugger.py::test_case_17a PASSED                      [ 19%]
pydevd> tests_python/test_debugger.py::test_case_18 PASSED                       [ 19%]
pydevd> tests_python/test_debugger.py::test_case_19 PASSED                       [ 19%]
pydevd> tests_python/test_debugger.py::test_case_20 PASSED                       [ 19%]
pydevd> tests_python/test_debugger.py::test_case_flask SKIPPED (No flask available) [ 19%]
pydevd> tests_python/test_debugger.py::test_case_django_a SKIPPED (No django available) [ 20%]
pydevd> tests_python/test_debugger.py::test_case_django_b SKIPPED (No django available) [ 20%]
pydevd> tests_python/test_debugger.py::test_case_django_template_inherits_no_exception SKIPPED (No django
available) [ 20%]
pydevd> tests_python/test_debugger.py::test_case_django_no_var_error SKIPPED (No django available) [ 20%]
pydevd> tests_python/test_debugger.py::test_case_django_no_attribute_exception_breakpoint[False] SKIPPED (
No django available) [ 20%]
pydevd> tests_python/test_debugger.py::test_case_django_no_attribute_exception_breakpoint[True] SKIPPED (N
o django available) [ 20%]
pydevd> tests_python/test_debugger.py::test_case_django_no_attribute_exception_breakpoint_and_regular_exce
pydevd> tests_python/test_debugger.py::test_case_django_invalid_template_exception_breakpoint[False] SKIPP
pydevd> tests_python/test_debugger.py::test_case_django_invalid_template_exception_breakpoint[True] SKIPPE
pydevd> tests_python/test_debugger.py::test_cython SKIPPED (No cython available) [ 21%]
pydevd> tests_python/test_debugger.py::test_case_qthread1 SKIPPED (No qt available) [ 21%]
pydevd> tests_python/test_debugger.py::test_case_qthread2 SKIPPED (No qt available) [ 21%]
pydevd> tests_python/test_debugger.py::test_case_qthread3 SKIPPED (No qt available) [ 21%]
pydevd> tests_python/test_debugger.py::test_case_qthread4 SKIPPED (No qt available) [ 21%]
pydevd> tests_python/test_debugger.py::test_m_switch PASSED                      [ 21%]
pydevd> tests_python/test_debugger.py::test_module_entry_point PASSED            [ 21%]
pydevd> tests_python/test_debugger.py::test_check_tracer_with_exceptions PASSED  [ 22%]
pydevd> tests_python/test_debugger.py::test_case_handled_and_unhandled_exception_generator[False-_debugger
_case_unhandled_exceptions_generator.py] PASSED [ 22%]
pydevd> tests_python/test_debugger.py::test_case_handled_and_unhandled_exception_generator[False-_debugger
_case_unhandled_exceptions_listcomp.py] PASSED [ 22%]
pydevd> tests_python/test_debugger.py::test_case_handled_and_unhandled_exception_generator[True-_debugger_
case_unhandled_exceptions_generator.py] PASSED [ 22%]
pydevd> tests_python/test_debugger.py::test_case_handled_and_unhandled_exception_generator[True-_debugger_
case_unhandled_exceptions_listcomp.py] PASSED [ 22%]
pydevd> tests_python/test_debugger.py::test_unhandled_exceptions_basic PASSED    [ 22%]
pydevd> tests_python/test_debugger.py::test_unhandled_exceptions_in_top_level1 PASSED [ 22%]
pydevd> tests_python/test_debugger.py::test_unhandled_exceptions_in_top_level2 PASSED [ 22%]
pydevd> tests_python/test_debugger.py::test_unhandled_exceptions_in_top_level3 PASSED [ 23%]
pydevd> tests_python/test_debugger.py::test_unhandled_exceptions_in_top_level4 PASSED [ 23%]
pydevd> tests_python/test_debugger.py::test_case_set_next_statement PASSED       [ 23%]
pydevd> tests_python/test_debugger.py::test_unhandled_exceptions_get_stack PASSED [ 23%]
pydevd> tests_python/test_debugger.py::test_case_throw_exc_reason_xml PASSED     [ 23%]
pydevd> tests_python/test_debugger.py::test_case_get_next_statement_targets PASSED [ 23%]
pydevd> tests_python/test_debugger.py::test_case_type_ext PASSED                 [ 23%]
pydevd> tests_python/test_debugger.py::test_case_variable_access PASSED          [ 23%]
pydevd> tests_python/test_debugger.py::test_case_event_ext PASSED                [ 24%]
pydevd> tests_python/test_debugger.py::test_case_writer_creation_deadlock PASSED [ 24%]
pydevd> tests_python/test_debugger.py::test_case_skip_breakpoints_in_exceptions PASSED [ 24%]
pydevd> tests_python/test_debugger.py::test_case_handled_exceptions0 PASSED      [ 24%]
pydevd> tests_python/test_debugger.py::test_case_handled_exceptions1 PASSED      [ 24%]
pydevd> tests_python/test_debugger.py::test_case_handled_exceptions2 PASSED      [ 24%]
pydevd> tests_python/test_debugger.py::test_case_handled_exceptions3 PASSED      [ 24%]
pydevd> tests_python/test_debugger.py::test_case_handled_exceptions4 PASSED      [ 24%]
pydevd> tests_python/test_debugger.py::test_case_settrace PASSED                 [ 25%]
pydevd> tests_python/test_debugger.py::test_case_scapy SKIPPED (This is *very* flaky.) [ 25%]
pydevd> tests_python/test_debugger.py::test_redirect_output PASSED               [ 25%]
pydevd> tests_python/test_debugger.py::test_linecache_xml PASSED                 [ 25%]
pydevd> tests_python/test_debugger.py::test_show_bytecode_xml PASSED             [ 25%]
pydevd> tests_python/test_debugger.py::test_evaluate_errors PASSED               [ 25%]
pydevd> tests_python/test_debugger.py::test_list_threads PASSED                  [ 25%]
pydevd> tests_python/test_debugger.py::test_case_print PASSED                    [ 25%]
pydevd> tests_python/test_debugger.py::test_case_lamdda PASSED                   [ 25%]
pydevd> tests_python/test_debugger.py::test_case_lamdda_multiline PASSED         [ 26%]
pydevd> tests_python/test_debugger.py::test_case_method_single_line PASSED       [ 26%]
pydevd> tests_python/test_debugger.py::test_case_suspension_policy PASSED        [ 26%]
pydevd> tests_python/test_debugger.py::test_case_get_thread_stack PASSED         [ 26%]
pydevd> tests_python/test_debugger.py::test_case_dump_threads_to_stderr PASSED   [ 26%]
pydevd> tests_python/test_debugger.py::test_stop_on_start_regular PASSED         [ 26%]
pydevd> tests_python/test_debugger.py::test_py_37_breakpoint[_debugger_case_breakpoint.py] PASSED [ 26%]
pydevd> tests_python/test_debugger.py::test_generator_cases[_debugger_case_generator_py2.py] PASSED [ 26%]
pydevd> tests_python/test_debugger.py::test_generator_cases[_debugger_case_generator_py3.py] PASSED [ 27%]
pydevd> tests_python/test_debugger.py::test_stop_on_start_m_switch PASSED        [ 27%]
pydevd> tests_python/test_debugger.py::test_stop_on_start_entry_point PASSED     [ 27%]
pydevd> tests_python/test_debugger.py::test_debug_zip_files PASSED               [ 27%]
pydevd> tests_python/test_debugger.py::test_multiprocessing_simple[_debugger_case_multiprocessing_2.py] FA
ILED [ 27%]
pydevd> tests_python/test_debugger.py::test_multiprocessing_simple[_debugger_case_multiprocessing.py] PASS
ED [ 27%]
pydevd> tests_python/test_debugger.py::test_multiprocessing_simple[_debugger_case_python_c.py] PASSED [ 27
%]
pydevd> tests_python/test_debugger.py::test_multiprocessing_simple[_debugger_case_multiprocessing_pool.py]
 FAILED [ 27%]
pydevd> tests_python/test_debugger.py::test_multiprocessing_with_stopped_breakpoints[0] PASSED [ 28%]
pydevd> tests_python/test_debugger.py::test_multiprocessing_with_stopped_breakpoints[1] PASSED [ 28%]
pydevd> tests_python/test_debugger.py::test_multiprocessing_with_stopped_breakpoints[2] PASSED [ 28%]
pydevd> tests_python/test_debugger.py::test_multiprocessing_with_stopped_breakpoints[3] PASSED [ 28%]
pydevd> tests_python/test_debugger.py::test_multiprocessing_with_stopped_breakpoints[4] PASSED [ 28%]
pydevd> tests_python/test_debugger.py::test_subprocess_quoted_args[_debugger_case_quoting.py] PASSED [ 28%
]
pydevd> tests_python/test_debugger.py::test_subprocess_quoted_args[_debugger_case_subprocess_zip.py] PASSE
D [ 28%]
pydevd> tests_python/test_debugger.py::test_remote_debugger_basic PASSED         [ 28%]
pydevd> tests_python/test_debugger.py::test_py_37_breakpoint_remote PASSED       [ 29%]
pydevd> tests_python/test_debugger.py::test_py_37_breakpoint_remote_no_import PASSED [ 29%]
pydevd> tests_python/test_debugger.py::test_remote_debugger_multi_proc[True] PASSED [ 29%]
pydevd> tests_python/test_debugger.py::test_remote_debugger_multi_proc[False] PASSED [ 29%]
pydevd> tests_python/test_debugger.py::test_remote_unhandled_exceptions[True] PASSED [ 29%]
pydevd> tests_python/test_debugger.py::test_remote_unhandled_exceptions[False] PASSED [ 29%]
pydevd> tests_python/test_debugger.py::test_trace_dispatch_correct PASSED        [ 29%]
pydevd> tests_python/test_debugger.py::test_case_single_notification_on_step PASSED [ 29%]
pydevd> tests_python/test_debugger.py::test_reload PASSED                        [ 30%]
pydevd> tests_python/test_debugger.py::test_custom_frames PASSED                 [ 30%]
pydevd> tests_python/test_debugger.py::test_gevent SKIPPED (Gevent not installed.) [ 30%]
pydevd> tests_python/test_debugger.py::test_gevent_show_paused_greenlets[True] SKIPPED (Gevent not install
ed.) [ 30%]
pydevd> tests_python/test_debugger.py::test_gevent_show_paused_greenlets[False] SKIPPED (Gevent not instal
led.) [ 30%]
pydevd> tests_python/test_debugger.py::test_gevent_remote SKIPPED (Gevent not installed.) [ 30%]
pydevd> tests_python/test_debugger.py::test_return_value PASSED                  [ 30%]
pydevd> tests_python/test_debugger.py::test_gettr_warning PASSED                 [ 30%]
pydevd> tests_python/test_debugger.py::test_run_pause_all_threads_single_notification[True] PASSED [ 31%]
pydevd> tests_python/test_debugger.py::test_run_pause_all_threads_single_notification[False] PASSED [ 31%]
pydevd> tests_python/test_debugger.py::test_top_level_exceptions_on_attach[scenario_uncaught] PASSED [ 31%
]
pydevd> tests_python/test_debugger.py::test_top_level_exceptions_on_attach[scenario_caught] PASSED [ 31%]
pydevd> tests_python/test_debugger.py::test_top_level_exceptions_on_attach[scenario_caught_and_uncaught] P
ASSED [ 31%]
pydevd> tests_python/test_debugger.py::test_frame_eval_limitations[_debugger_case_tracing.py-break_at_line
s0] PASSED [ 31%]
pydevd> tests_python/test_debugger.py::test_frame_eval_limitations[_debugger_case_tracing.py-break_at_line
s1] PASSED [ 31%]
pydevd> tests_python/test_debugger.py::test_frame_eval_limitations[_debugger_case_tracing.py-break_at_line
s2] PASSED [ 31%]
pydevd> tests_python/test_debugger.py::test_frame_eval_limitations[_debugger_case_tracing.py-break_at_line
s3] PASSED [ 31%]
pydevd> tests_python/test_debugger.py::test_frame_eval_limitations[_debugger_case_tracing.py-break_at_line
s4] PASSED [ 32%]
pydevd> tests_python/test_debugger.py::test_frame_eval_limitations[_debugger_case_tracing.py-break_at_line
s5] PASSED [ 32%]
pydevd> tests_python/test_debugger.py::test_frame_eval_limitations[_debugger_case_tracing.py-break_at_line
s6] PASSED [ 32%]
pydevd> tests_python/test_debugger.py::test_frame_eval_limitations[_debugger_case_tracing.py-break_at_line
s7] PASSED [ 32%]
pydevd> tests_python/test_debugger.py::test_step_return_my_code PASSED           [ 32%]
pydevd> tests_python/test_debugger.py::test_smart_step_into_case1 PASSED         [ 32%]
pydevd> tests_python/test_debugger.py::test_smart_step_into_case2 PASSED         [ 32%]
pydevd> tests_python/test_debugger.py::test_smart_step_into_case3 PASSED         [ 32%]
pydevd> tests_python/test_debugger.py::test_step_over_my_code PASSED             [ 33%]
pydevd> tests_python/test_debugger.py::test_sysexit_on_filtered_file PASSED      [ 33%]
pydevd> tests_python/test_debugger.py::test_exception_not_on_filtered_file[handled_once] PASSED [ 33%]
pydevd> tests_python/test_debugger.py::test_exception_not_on_filtered_file[handled_multiple] PASSED [ 33%]
pydevd> tests_python/test_debugger.py::test_exception_not_on_filtered_file[unhandled] PASSED [ 33%]
pydevd> tests_python/test_debugger.py::test_exception_on_filtered_file PASSED    [ 33%]
pydevd> tests_python/test_debugger.py::test_step_over_my_code_global_settings[step_over-environ0] PASSED [
 33%]
pydevd> tests_python/test_debugger.py::test_step_over_my_code_global_settings[step_over-environ1] PASSED [
 33%]
pydevd> tests_python/test_debugger.py::test_step_over_my_code_global_settings[step_over-environ2] PASSED [
 34%]
pydevd> tests_python/test_debugger.py::test_step_over_my_code_global_settings[step_return-environ0] PASSED
 [ 34%]
pydevd> tests_python/test_debugger.py::test_step_over_my_code_global_settings[step_return-environ1] PASSED
 [ 34%]
pydevd> tests_python/test_debugger.py::test_step_over_my_code_global_settings[step_return-environ2] PASSED
 [ 34%]
pydevd> tests_python/test_debugger.py::test_step_over_my_code_global_settings[step_in-environ0] PASSED [ 3
4%]
pydevd> tests_python/test_debugger.py::test_step_over_my_code_global_settings[step_in-environ1] PASSED [ 3
4%]
pydevd> tests_python/test_debugger.py::test_step_over_my_code_global_settings[step_in-environ2] PASSED [ 3
4%]
pydevd> tests_python/test_debugger.py::test_step_over_my_code_global_setting_and_explicit_include PASSED [
 34%]
pydevd> tests_python/test_debugger.py::test_access_token PASSED                  [ 35%]
pydevd> tests_python/test_debugger.py::test_namedtuple PASSED                    [ 35%]
pydevd> tests_python/test_debugger.py::test_matplotlib_activation PASSED         [ 35%]
pydevd> tests_python/test_debugger.py::test_generator_step_over_basic[_debugger_case_generator3.py] PASSED
 [ 35%]
pydevd> tests_python/test_debugger.py::test_generator_step_over_basic[_debugger_case_generator.py] PASSED
[ 35%]
pydevd> tests_python/test_debugger.py::test_generator_step_over_basic[_debugger_case_generator2.py] PASSED
 [ 35%]
pydevd> tests_python/test_debugger.py::test_generator_step_return[_debugger_case_generator3.py] PASSED [ 3
5%]
pydevd> tests_python/test_debugger.py::test_generator_step_return[_debugger_case_generator.py] PASSED [ 35
%]
pydevd> tests_python/test_debugger.py::test_generator_step_return[_debugger_case_generator2.py] PASSED [ 3
6%]
pydevd> tests_python/test_debugger.py::test_stepin_not_my_code_coroutine PASSED  [ 36%]
pydevd> tests_python/test_debugger.py::test_generator_step_in PASSED             [ 36%]
pydevd> tests_python/test_debugger.py::test_asyncio_step_over_basic[_debugger_case_asyncio.py] PASSED [ 36
%]
pydevd> tests_python/test_debugger.py::test_asyncio_step_over_basic[_debugger_case_trio.py] PASSED [ 36%]
pydevd> tests_python/test_debugger.py::test_asyncio_step_over_end_of_function[_debugger_case_asyncio.py] P
ASSED [ 36%]
pydevd> tests_python/test_debugger.py::test_asyncio_step_over_end_of_function[_debugger_case_trio.py] PASS
ED [ 36%]
pydevd> tests_python/test_debugger.py::test_asyncio_step_in[_debugger_case_asyncio.py] PASSED [ 36%]
pydevd> tests_python/test_debugger.py::test_asyncio_step_in[_debugger_case_trio.py] PASSED [ 37%]
pydevd> tests_python/test_debugger.py::test_asyncio_step_return[_debugger_case_asyncio.py] PASSED [ 37%]
pydevd> tests_python/test_debugger.py::test_asyncio_step_return[_debugger_case_trio.py] PASSED [ 37%]
pydevd> tests_python/test_debugger.py::test_notify_stdin PASSED                  [ 37%]
pydevd> tests_python/test_debugger.py::test_frame_eval_mode_corner_case_01 PASSED [ 37%]
pydevd> tests_python/test_debugger.py::test_frame_eval_mode_corner_case_02 PASSED [ 37%]
pydevd> tests_python/test_debugger.py::test_frame_eval_mode_corner_case_03 PASSED [ 37%]
pydevd> tests_python/test_debugger.py::test_frame_eval_mode_corner_case_04 PASSED [ 37%]
pydevd> tests_python/test_debugger.py::test_frame_eval_mode_corner_case_many[break except] PASSED [ 37%]
pydevd> tests_python/test_debugger.py::test_frame_eval_mode_corner_case_many[break with] PASSED [ 38%]
pydevd> tests_python/test_debugger.py::test_frame_eval_mode_corner_case_many[break try 1] PASSED [ 38%]
pydevd> tests_python/test_debugger.py::test_frame_eval_mode_corner_case_many[break try 2] PASSED [ 38%]
pydevd> tests_python/test_debugger.py::test_frame_eval_mode_corner_case_many[break finally 1] PASSED [ 38%
]
pydevd> tests_python/test_debugger.py::test_frame_eval_mode_corner_case_many[break except 2] PASSED [ 38%]
pydevd> tests_python/test_debugger.py::test_frame_eval_mode_corner_case_many[break finally 2] PASSED [ 38%
]
pydevd> tests_python/test_debugger.py::test_frame_eval_mode_corner_case_many[break finally 3] PASSED [ 38%
]
pydevd> tests_python/test_debugger.py::test_frame_eval_mode_corner_case_many[break finally 4] PASSED [ 38%
]
pydevd> tests_python/test_debugger.py::test_frame_eval_mode_corner_case_many[break in dict] PASSED [ 39%]
pydevd> tests_python/test_debugger.py::test_frame_eval_mode_corner_case_many[break else] PASSED [ 39%]
pydevd> tests_python/test_debugger.py::test_debugger_shadowed_imports[module_name_and_content0] PASSED [ 3
9%]
pydevd> tests_python/test_debugger.py::test_debugger_shadowed_imports[module_name_and_content1] PASSED [ 3
9%]
pydevd> tests_python/test_debugger.py::test_debugger_hide_pydevd_threads PASSED  [ 39%]
pydevd> tests_python/test_debugger_json.py::test_case_json_logpoints[basic] PASSED [ 39%]
pydevd> tests_python/test_debugger_json.py::test_case_json_logpoints[condition] PASSED [ 39%]
pydevd> tests_python/test_debugger_json.py::test_case_json_logpoints[hitCondition] PASSED [ 39%]
pydevd> tests_python/test_debugger_json.py::test_case_json_logpoint_and_step_failure_ok PASSED [ 40%]
pydevd> tests_python/test_debugger_json.py::test_case_json_logpoint_and_step_still_prints PASSED [ 40%]
pydevd> tests_python/test_debugger_json.py::test_case_json_hit_count_and_step PASSED [ 40%]
pydevd> tests_python/test_debugger_json.py::test_case_json_hit_condition_error PASSED [ 40%]
pydevd> tests_python/test_debugger_json.py::test_case_process_event PASSED       [ 40%]
pydevd> tests_python/test_debugger_json.py::test_case_json_change_breaks PASSED  [ 40%]
pydevd> tests_python/test_debugger_json.py::test_case_handled_exception_no_break_on_generator PASSED [ 40%
]
pydevd> tests_python/test_debugger_json.py::test_case_throw_exc_reason PASSED    [ 40%]
pydevd> tests_python/test_debugger_json.py::test_case_throw_exc_reason_shown PASSED [ 41%]
pydevd> tests_python/test_debugger_json.py::test_case_handled_exception_breaks PASSED [ 41%]
pydevd> tests_python/test_debugger_json.py::test_case_user_unhandled_exception[False] PASSED [ 41%]
pydevd> tests_python/test_debugger_json.py::test_case_user_unhandled_exception[True] PASSED [ 41%]
pydevd> tests_python/test_debugger_json.py::test_case_user_unhandled_exception_coroutine[False] PASSED [ 4
1%]
pydevd> tests_python/test_debugger_json.py::test_case_user_unhandled_exception_coroutine[True] PASSED [ 41
%]
pydevd> tests_python/test_debugger_json.py::test_case_user_unhandled_exception_dont_stop PASSED [ 41%]
pydevd> tests_python/test_debugger_json.py::test_case_user_unhandled_exception_stop_on_yield PASSED [ 41%]
pydevd> tests_python/test_debugger_json.py::test_case_unhandled_exception_just_my_code[True-absolute] PASS
ED [ 42%]
pydevd> tests_python/test_debugger_json.py::test_case_unhandled_exception_just_my_code[True-relative] PASS
ED [ 42%]
pydevd> tests_python/test_debugger_json.py::test_case_unhandled_exception_just_my_code[False-absolute] PAS
SED [ 42%]
pydevd> tests_python/test_debugger_json.py::test_case_unhandled_exception_just_my_code[False-relative] PAS
SED [ 42%]
pydevd> tests_python/test_debugger_json.py::test_case_stop_async_iteration_exception PASSED [ 42%]
pydevd> tests_python/test_debugger_json.py::test_case_unhandled_exception[_debugger_case_unhandled_excepti
ons.py] PASSED [ 42%]
pydevd> tests_python/test_debugger_json.py::test_case_unhandled_exception[_debugger_case_unhandled_excepti
ons_custom.py] PASSED [ 42%]
pydevd> tests_python/test_debugger_json.py::test_case_unhandled_exception_generator[_debugger_case_unhandl
ed_exceptions_generator.py] PASSED [ 42%]
pydevd> tests_python/test_debugger_json.py::test_case_unhandled_exception_generator[_debugger_case_unhandl
ed_exceptions_listcomp.py] PASSED [ 43%]
pydevd> tests_python/test_debugger_json.py::test_case_sys_exit_unhandled_exception PASSED [ 43%]
pydevd> tests_python/test_debugger_json.py::test_case_sys_exit_0_unhandled_exception[_debugger_case_sysexi
t_0.py-True] PASSED [ 43%]
pydevd> tests_python/test_debugger_json.py::test_case_sys_exit_0_unhandled_exception[_debugger_case_sysexi
t_0.py-False] PASSED [ 43%]
pydevd> tests_python/test_debugger_json.py::test_case_sys_exit_0_unhandled_exception[_debugger_case_sysexi
t_none.py-True] PASSED [ 43%]
pydevd> tests_python/test_debugger_json.py::test_case_sys_exit_0_unhandled_exception[_debugger_case_sysexi
t_none.py-False] PASSED [ 43%]
pydevd> tests_python/test_debugger_json.py::test_case_sys_exit_0_handled_exception[True] PASSED [ 43%]
pydevd> tests_python/test_debugger_json.py::test_case_sys_exit_0_handled_exception[False] PASSED [ 43%]
pydevd> tests_python/test_debugger_json.py::test_case_handled_exception_breaks_by_type PASSED [ 43%]
pydevd> tests_python/test_debugger_json.py::test_case_json_protocol PASSED       [ 44%]
pydevd> tests_python/test_debugger_json.py::test_case_started_exited_threads_protocol PASSED [ 44%]
pydevd> tests_python/test_debugger_json.py::test_case_path_translation_not_skipped PASSED [ 44%]
pydevd> tests_python/test_debugger_json.py::test_case_exclude_double_step PASSED [ 44%]
pydevd> tests_python/test_debugger_json.py::test_case_update_rules PASSED        [ 44%]
pydevd> tests_python/test_debugger_json.py::test_case_skipping_filters[set_exclude_launch_module_full] PAS
SED [ 44%]
pydevd> tests_python/test_debugger_json.py::test_case_skipping_filters[set_exclude_launch_module_prefix] P
ASSED [ 44%]
pydevd> tests_python/test_debugger_json.py::test_case_skipping_filters[set_exclude_launch_path_match_filen
ame] PASSED [ 44%]
pydevd> tests_python/test_debugger_json.py::test_case_skipping_filters[set_exclude_launch_path_match_folde
r] PASSED [ 45%]
pydevd> tests_python/test_debugger_json.py::test_case_skipping_filters[set_just_my_code] PASSED [ 45%]
pydevd> tests_python/test_debugger_json.py::test_case_skipping_filters[set_just_my_code_and_include] PASSE
D [ 45%]
pydevd> tests_python/test_debugger_json.py::test_case_completions_json PASSED    [ 45%]
pydevd> tests_python/test_debugger_json.py::test_modules PASSED                  [ 45%]
pydevd> tests_python/test_debugger_json.py::test_dict_ordered PASSED             [ 45%]
pydevd> tests_python/test_debugger_json.py::test_dict_contents PASSED            [ 45%]
pydevd> tests_python/test_debugger_json.py::test_stack_and_variables_dict PASSED [ 45%]
pydevd> tests_python/test_debugger_json.py::test_variables_with_same_name PASSED [ 46%]
pydevd> tests_python/test_debugger_json.py::test_hasattr_failure PASSED          [ 46%]
pydevd> tests_python/test_debugger_json.py::test_getattr_warning PASSED          [ 46%]
pydevd> tests_python/test_debugger_json.py::test_warning_on_repl PASSED          [ 46%]
pydevd> tests_python/test_debugger_json.py::test_evaluate_none PASSED            [ 46%]
pydevd> tests_python/test_debugger_json.py::test_evaluate_numpy PASSED           [ 46%]
pydevd> tests_python/test_debugger_json.py::test_evaluate_name_mangling PASSED   [ 46%]
pydevd> tests_python/test_debugger_json.py::test_evaluate_no_name_mangling PASSED [ 46%]
pydevd> tests_python/test_debugger_json.py::test_evaluate_block_repl PASSED      [ 47%]
pydevd> tests_python/test_debugger_json.py::test_evaluate_block_clipboard PASSED [ 47%]
pydevd> tests_python/test_debugger_json.py::test_exception_on_dir PASSED         [ 47%]
pydevd> tests_python/test_debugger_json.py::test_return_value_regular[True-step_in] PASSED [ 47%]
pydevd> tests_python/test_debugger_json.py::test_return_value_regular[True-step_next] PASSED [ 47%]
pydevd> tests_python/test_debugger_json.py::test_return_value_regular[True-step_out] PASSED [ 47%]
pydevd> tests_python/test_debugger_json.py::test_return_value_regular[False-step_in] PASSED [ 47%]
pydevd> tests_python/test_debugger_json.py::test_return_value_regular[False-step_next] PASSED [ 47%]
pydevd> tests_python/test_debugger_json.py::test_return_value_regular[False-step_out] PASSED [ 48%]
pydevd> tests_python/test_debugger_json.py::test_stack_and_variables_set_and_list PASSED [ 48%]
pydevd> tests_python/test_debugger_json.py::test_evaluate_unicode PASSED         [ 48%]
pydevd> tests_python/test_debugger_json.py::test_evaluate_exec_unicode PASSED    [ 48%]
pydevd> tests_python/test_debugger_json.py::test_evaluate_repl_redirect PASSED   [ 48%]
pydevd> tests_python/test_debugger_json.py::test_evaluate_no_double_exec PASSED  [ 48%]
pydevd> tests_python/test_debugger_json.py::test_evaluate_variable_references PASSED [ 48%]
pydevd> tests_python/test_debugger_json.py::test_set_expression PASSED           [ 48%]
pydevd> tests_python/test_debugger_json.py::test_set_expression_failures PASSED  [ 49%]
pydevd> tests_python/test_debugger_json.py::test_get_variable_errors PASSED      [ 49%]
pydevd> tests_python/test_debugger_json.py::test_set_variable_failure PASSED     [ 49%]
pydevd> tests_python/test_debugger_json.py::test_set_variable_multiple_cases[_check_tuple] PASSED [ 49%]
pydevd> tests_python/test_debugger_json.py::test_set_variable_multiple_cases[_check_set] PASSED [ 49%]
pydevd> tests_python/test_debugger_json.py::test_set_variable_multiple_cases[_check_list] PASSED [ 49%]
pydevd> tests_python/test_debugger_json.py::test_set_variable_multiple_cases[_check_dict_subclass] PASSED
[ 49%]
pydevd> tests_python/test_debugger_json.py::test_get_variables_corner_case PASSED [ 49%]
pydevd> tests_python/test_debugger_json.py::test_stack_and_variables PASSED      [ 50%]
pydevd> tests_python/test_debugger_json.py::test_hex_variables PASSED            [ 50%]
pydevd> tests_python/test_debugger_json.py::test_stopped_event PASSED            [ 50%]
pydevd> tests_python/test_debugger_json.py::test_pause_and_continue PASSED       [ 50%]
pydevd> tests_python/test_debugger_json.py::test_step_out_multi_threads[False] PASSED [ 50%]
pydevd> tests_python/test_debugger_json.py::test_step_out_multi_threads[True] PASSED [ 50%]
pydevd> tests_python/test_debugger_json.py::test_step_next_step_in_multi_threads[step_next-True] PASSED [
50%]
pydevd> tests_python/test_debugger_json.py::test_step_next_step_in_multi_threads[step_next-False] PASSED [
 50%]
pydevd> tests_python/test_debugger_json.py::test_step_next_step_in_multi_threads[step_in-True] PASSED [ 50
%]
pydevd> tests_python/test_debugger_json.py::test_step_next_step_in_multi_threads[step_in-False] PASSED [ 5
1%]
pydevd> tests_python/test_debugger_json.py::test_stepping PASSED                 [ 51%]
pydevd> tests_python/test_debugger_json.py::test_evaluate PASSED                 [ 51%]
pydevd> tests_python/test_debugger_json.py::test_evaluate_failures PASSED        [ 51%]
pydevd> tests_python/test_debugger_json.py::test_evaluate_exception_trace FAILED [ 51%]
pydevd> tests_python/test_debugger_json.py::test_exception_details[default] PASSED [ 51%]
pydevd> tests_python/test_debugger_json.py::test_exception_details[all] PASSED   [ 51%]
pydevd> tests_python/test_debugger_json.py::test_exception_details[10] PASSED    [ 51%]
pydevd> tests_python/test_debugger_json.py::test_stack_levels PASSED             [ 52%]
pydevd> tests_python/test_debugger_json.py::test_breakpoint_adjustment PASSED    [ 52%]
pydevd> tests_python/test_debugger_json.py::test_goto PASSED                     [ 52%]
pydevd> tests_python/test_debugger_json.py::test_set_debugger_property[dont_trace] PASSED [ 52%]
pydevd> tests_python/test_debugger_json.py::test_set_debugger_property[trace] PASSED [ 52%]
pydevd> tests_python/test_debugger_json.py::test_set_debugger_property[change_pattern] PASSED [ 52%]
pydevd> tests_python/test_debugger_json.py::test_set_debugger_property[dont_trace_after_start] PASSED [ 52
%]
pydevd> tests_python/test_debugger_json.py::test_source_mapping_errors PASSED    [ 52%]
pydevd> tests_python/test_debugger_json.py::test_source_mapping_base[True-_debugger_case_source_mapping.py
] PASSED [ 53%]
pydevd> tests_python/test_debugger_json.py::test_source_mapping_base[True-_debugger_case_source_mapping_an
d_reference.py] PASSED [ 53%]
pydevd> tests_python/test_debugger_json.py::test_source_mapping_base[False-_debugger_case_source_mapping.p
y] PASSED [ 53%]
pydevd> tests_python/test_debugger_json.py::test_source_mapping_base[False-_debugger_case_source_mapping_a
nd_reference.py] PASSED [ 53%]
pydevd> tests_python/test_debugger_json.py::test_source_mapping_just_my_code PASSED [ 53%]
pydevd> tests_python/test_debugger_json.py::test_source_mapping_goto_target PASSED [ 53%]
pydevd> tests_python/test_debugger_json.py::test_process_autoreload_cherrypy SKIPPED (No CherryPy availabl
e / not ok in Windows.) [ 53%]
pydevd> tests_python/test_debugger_json.py::test_wait_for_attach_debugpy_mode PASSED [ 53%]
pydevd> tests_python/test_debugger_json.py::test_wait_for_attach PASSED          [ 54%]
pydevd> tests_python/test_debugger_json.py::test_wait_for_attach_gevent SKIPPED (Gevent not installed.) [
54%]
pydevd> tests_python/test_debugger_json.py::test_gevent_show_paused_greenlets[True] SKIPPED (Gevent not in
stalled.) [ 54%]
pydevd> tests_python/test_debugger_json.py::test_gevent_show_paused_greenlets[False] SKIPPED (Gevent not i
nstalled.) [ 54%]
pydevd> tests_python/test_debugger_json.py::test_gevent_subprocess_not_python SKIPPED (Gevent not installe
d.) [ 54%]
pydevd> tests_python/test_debugger_json.py::test_gevent_subprocess_python SKIPPED (Gevent not installed.)
[ 54%]
pydevd> tests_python/test_debugger_json.py::test_notify_gevent SKIPPED (Gevent not installed / Sometimes t
pydevd> tests_python/test_debugger_json.py::test_ppid PASSED                     [ 54%]
pydevd> tests_python/test_debugger_json.py::test_source_reference_no_file PASSED [ 55%]
pydevd> tests_python/test_debugger_json.py::test_linecache_json_existing_file PASSED [ 55%]
pydevd> tests_python/test_debugger_json.py::test_linecache_json PASSED           [ 55%]
pydevd> tests_python/test_debugger_json.py::test_show_bytecode_json PASSED       [ 55%]
pydevd> tests_python/test_debugger_json.py::test_case_django_no_attribute_exception_breakpoint[False] SKIP
PED (No django available) [ 55%]
pydevd> tests_python/test_debugger_json.py::test_case_django_no_attribute_exception_breakpoint[True] SKIPP
ED (No django available) [ 55%]
pydevd> tests_python/test_debugger_json.py::test_case_django_line_validation SKIPPED (No django available)
 [ 55%]
pydevd> tests_python/test_debugger_json.py::test_case_flask_line_validation SKIPPED (No flask available) [
 55%]
pydevd> tests_python/test_debugger_json.py::test_case_flask_exceptions[False] SKIPPED (No flask available)
 [ 56%]
pydevd> tests_python/test_debugger_json.py::test_case_flask_exceptions[True] SKIPPED (No flask available)
pydevd> tests_python/test_debugger_json.py::test_redirect_output PASSED          [ 56%]
pydevd> tests_python/test_debugger_json.py::test_listen_dap_messages PASSED      [ 56%]
pydevd> tests_python/test_debugger_json.py::test_remote_debugger_basic PASSED    [ 56%]
pydevd> tests_python/test_debugger_json.py::test_subprocess_pydevd_customization[] PASSED [ 56%]
pydevd> tests_python/test_debugger_json.py::test_subprocess_pydevd_customization[--use-c-switch] PASSED [
56%]
pydevd> tests_python/test_debugger_json.py::test_subprocess_pydevd_customization[--posix-spawn] PASSED [ 5
6%]
pydevd> tests_python/test_debugger_json.py::test_subprocess_then_fork PASSED     [ 56%]
pydevd> tests_python/test_debugger_json.py::test_no_subprocess_patching[True] PASSED [ 57%]
pydevd> tests_python/test_debugger_json.py::test_module_crash PASSED             [ 57%]
pydevd> tests_python/test_debugger_json.py::test_pydevd_systeminfo PASSED        [ 57%]
pydevd> tests_python/test_debugger_json.py::test_access_token PASSED             [ 57%]
pydevd> tests_python/test_debugger_json.py::test_stop_on_entry PASSED            [ 57%]
pydevd> tests_python/test_debugger_json.py::test_stop_on_entry2 PASSED           [ 57%]
pydevd> tests_python/test_debugger_json.py::test_debug_options[True] PASSED      [ 57%]
pydevd> tests_python/test_debugger_json.py::test_debug_options[False] PASSED     [ 57%]
pydevd> tests_python/test_debugger_json.py::test_gui_event_loop_qt5 SKIPPED (PySide2 not available) [ 58%]
pydevd> tests_python/test_debugger_json.py::test_just_my_code_debug_option_deprecated[True] PASSED [ 58%]
pydevd> tests_python/test_debugger_json.py::test_just_my_code_debug_option_deprecated[False] PASSED [ 58%]
pydevd> tests_python/test_debugger_json.py::test_send_invalid_messages PASSED    [ 58%]
pydevd> tests_python/test_debugger_json.py::test_send_json_message PASSED        [ 58%]
pydevd> tests_python/test_debugger_json.py::test_global_scope PASSED             [ 58%]
pydevd> tests_python/test_debugger_json.py::test_variable_presentation[var_presentation0-_check_inline_var
_presentation] PASSED [ 58%]
pydevd> tests_python/test_debugger_json.py::test_variable_presentation[var_presentation1-_check_hide_var_p
resentation] PASSED [ 58%]
pydevd> tests_python/test_debugger_json.py::test_variable_presentation[var_presentation2-_check_class_grou
p_special_inline_presentation] PASSED [ 59%]
pydevd> tests_python/test_debugger_json.py::test_debugger_case_deadlock_thread_eval PASSED [ 59%]
pydevd> tests_python/test_debugger_json.py::test_debugger_case_breakpoint_on_unblock_thread_eval PASSED [
59%]
pydevd> tests_python/test_debugger_json.py::test_debugger_case_unblock_manually PASSED [ 59%]
pydevd> tests_python/test_debugger_json.py::test_debugger_case_deadlock_notify_evaluate_timeout PASSED [ 5
9%]
pydevd> tests_python/test_debugger_json.py::test_debugger_case_deadlock_interrupt_thread PASSED [ 59%]
pydevd> tests_python/test_debugger_json.py::test_debugger_case_symlink[True-True] PASSED [ 59%]
pydevd> tests_python/test_debugger_json.py::test_debugger_case_symlink[True-False] PASSED [ 59%]
pydevd> tests_python/test_debugger_json.py::test_debugger_case_symlink[False-True] PASSED [ 60%]
pydevd> tests_python/test_debugger_json.py::test_debugger_case_symlink[False-False] PASSED [ 60%]
pydevd> tests_python/test_debugger_json.py::test_debugger_case_sensitive SKIPPED (Linux only test.) [ 60%]
pydevd> tests_python/test_debugger_json.py::test_native_threads SKIPPED (Windows only test and only Python
 3.6 onwards.) [ 60%]
pydevd> tests_python/test_debugger_json.py::test_code_reload PASSED              [ 60%]
pydevd> tests_python/test_debugger_json.py::test_step_into_target_basic PASSED   [ 60%]
pydevd> tests_python/test_debugger_json.py::test_step_into_target_multiple PASSED [ 60%]
pydevd> tests_python/test_debugger_json.py::test_step_into_target_genexpr PASSED [ 60%]
pydevd> tests_python/test_debugger_json.py::test_function_breakpoints_basic PASSED [ 61%]
pydevd> tests_python/test_debugger_json.py::test_function_breakpoints_async PASSED [ 61%]
pydevd> tests_python/test_debugger_json.py::test_pandas SKIPPED (Pandas not installed.) [ 61%]
pydevd> tests_python/test_debugger_json.py::test_same_lineno_and_filename PASSED [ 61%]
pydevd> tests_python/test_debugger_json.py::test_replace_process PASSED          [ 61%]
pydevd> tests_python/test_debugger_json.py::test_use_real_path_and_not_links[True] PASSED [ 61%]
pydevd> tests_python/test_debugger_json.py::test_use_real_path_and_not_links[False] PASSED [ 61%]
pydevd> tests_python/test_debugger_json.py::test_ipython_stepping_basic PASSED   [ 61%]
pydevd> tests_python/test_debugger_json.py::test_ipython_stepping_step_in PASSED [ 62%]
pydevd> tests_python/test_debugger_json.py::test_ipython_stepping_step_in_justmycode PASSED [ 62%]
pydevd> tests_python/test_debugger_json.py::test_logging_api PASSED              [ 62%]
pydevd> tests_python/test_debugger_json.py::test_soft_terminate[False] PASSED    [ 62%]
pydevd> tests_python/test_debugger_json.py::test_soft_terminate[True] PASSED     [ 62%]
pydevd> tests_python/test_dump_threads.py::test_dump_threads PASSED              [ 62%]
pydevd> tests_python/test_evaluate_expression.py::test_evaluate_expression_basic PASSED [ 62%]
pydevd> tests_python/test_evaluate_expression.py::test_evaluate_expression_1 PASSED [ 62%]
pydevd> tests_python/test_evaluate_expression.py::test_evaluate_expression_2 PASSED [ 62%]
pydevd> tests_python/test_evaluate_expression.py::test_evaluate_expression_3 PASSED [ 63%]
pydevd> tests_python/test_evaluate_expression.py::test_evaluate_expression_4 PASSED [ 63%]
pydevd> tests_python/test_evaluate_expression.py::test_evaluate_expression_access_globals PASSED [ 63%]
pydevd> tests_python/test_evaluate_expression.py::test_evaluate_expression_create_none PASSED [ 63%]
pydevd> tests_python/test_evaluate_expression.py::test_evaluate_expression_delete_var PASSED [ 63%]
pydevd> tests_python/test_evaluate_expression.py::test_evaluate_expression_5 PASSED [ 63%]
pydevd> tests_python/test_evaluate_expression.py::test_evaluate_expression_async_exec PASSED [ 63%]
pydevd> tests_python/test_evaluate_expression.py::test_evaluate_expression_async_exec_as_eval PASSED [ 63%
pydevd> tests_python/test_evaluate_expression.py::test_evaluate_expression_async_exec_error PASSED [ 64%]
pydevd> tests_python/test_evaluate_expression.py::test_evaluate_expression_async_eval PASSED [ 64%]
pydevd> tests_python/test_evaluate_expression.py::test_evaluate_expression_async_eval_error PASSED [ 64%]
pydevd> tests_python/test_evaluate_expression.py::test_evaluate_expression_name_mangling PASSED [ 64%]
pydevd> tests_python/test_extract_token.py::test_isidentifier PASSED             [ 64%]
pydevd> tests_python/test_extract_token.py::test_extract_token_and_qualifier PASSED [ 64%]
pydevd> tests_python/test_fixtures.py::test_fixture_reader_thread1 PASSED        [ 64%]
pydevd> tests_python/test_fixtures.py::test_fixture_reader_thread2 PASSED        [ 64%]
pydevd> tests_python/test_fixtures.py::test_fixture_reader_thread3 PASSED        [ 65%]
pydevd> tests_python/test_frame_eval_and_tracing.py::test_step_and_resume SKIPPED (Requires CPython >= 3.6
) [ 65%]
pydevd> tests_python/test_frame_eval_and_tracing.py::test_step_return SKIPPED (Requires CPython >= 3.6) [
65%]
pydevd> tests_python/test_frame_eval_and_tracing.py::test_add_break_while_running SKIPPED (Requires CPytho
n >= 3.6) [ 65%]
pydevd> tests_python/test_frame_eval_and_tracing.py::test_exc_break SKIPPED (Requires CPython >= 3.6) [ 65
%]
pydevd> tests_python/test_frame_eval_and_tracing.py::test_add_exc_break_while_running SKIPPED (Requires CP
ython >= 3.6) [ 65%]
pydevd> tests_python/test_frame_eval_and_tracing.py::test_add_termination_exc_break SKIPPED (Requires CPyt
pydevd> tests_python/test_frame_eval_and_tracing.py::test_frame_eval_whitebox_test SKIPPED (Requires CPyth
pydevd> tests_python/test_frame_eval_and_tracing.py::test_frame_eval_change_breakpoints SKIPPED (Requires
pydevd> tests_python/test_frame_eval_and_tracing.py::test_generator_code_cache SKIPPED (Requires CPython >
pydevd> tests_python/test_frame_eval_and_tracing.py::test_break_line_1 SKIPPED (Requires CPython >= 3.6) [
pydevd> tests_python/test_frame_evaluator.py::test_thread_info[0] SKIPPED (Requires CPython >= 3.6) [ 66%]
pydevd> tests_python/test_frame_evaluator.py::test_thread_info[1] SKIPPED (Requires CPython >= 3.6) [ 66%]
pydevd> tests_python/test_frame_evaluator.py::test_func_code_info[0] SKIPPED (Requires CPython >= 3.6) [ 6
pydevd> tests_python/test_frame_evaluator.py::test_func_code_info[1] SKIPPED (Requires CPython >= 3.6) [ 6
pydevd> tests_python/test_frame_evaluator.py::test_generate_code_with_breakpoints SKIPPED (Requires CPytho
pydevd> tests_python/test_frame_utils.py::test_create_frames_list_from_traceback PASSED [ 67%]
pydevd> tests_python/test_frame_utils.py::test_collect_anchors_subscript[False] SKIPPED (Python 3.11 requi
pydevd> tests_python/test_frame_utils.py::test_collect_anchors_subscript[True] SKIPPED (Python 3.11 requir
pydevd> tests_python/test_frame_utils.py::test_collect_anchors_binop_1[False] SKIPPED (Python 3.11 require
pydevd> tests_python/test_frame_utils.py::test_collect_anchors_binop_1[True] SKIPPED (Python 3.11 required
pydevd> tests_python/test_frame_utils.py::test_collect_anchors_binop_2[False] SKIPPED (Python 3.11 require
pydevd> tests_python/test_frame_utils.py::test_collect_anchors_binop_2[True] SKIPPED (Python 3.11 required
pydevd> tests_python/test_null.py::test_null PASSED                              [ 67%]
pydevd> tests_python/test_process_command_line.py::Test::testProcessCommandLine PASSED [ 68%]
pydevd> tests_python/test_process_command_line.py::Test::testProcessCommandLine2 PASSED [ 68%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey PASSED                    [ 68%]
pydevd> tests_python/test_pydev_monkey.py::test_str_to_args_windows PASSED       [ 68%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_return_original_args PASSED [ 68%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_pathlib_args PASSED [ 68%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_wrong_object_type PASSED [ 68%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_wrong_object_type_2 PASSED [ 68%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_module_subprocess_pathlib PASSED [ 68%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_indc PASSED    [ 69%]
pydevd> tests_python/test_pydev_monkey.py::test_separate_future_imports PASSED   [ 69%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_indc_future_import PASSED [ 69%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_indc_future_import2 PASSED [ 69%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_indc2 PASSED   [ 69%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_x_flag PASSED  [ 69%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_flag_in_single_arg_1 PASSED [ 69%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_flag_in_single_arg_2 PASSED [ 69%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_flag_in_single_arg_3 PASSED [ 70%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_x_flag_inline PASSED [ 70%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_c_flag_inline PASSED [ 70%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_module PASSED  [ 70%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_unbuffered_module PASSED [ 70%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_module_inline PASSED [ 70%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_module_inline2 PASSED [ 70%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_no_indc PASSED [ 70%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_no_indc_with_pydevd PASSED [ 71%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_no_indc_without_pydevd PASSED [ 71%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_c_program_arg[True] PASSED [ 71%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_c_program_arg[False] PASSED [ 71%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_module_single_arg PASSED [ 71%]
pydevd> tests_python/test_pydev_monkey.py::test_monkey_patch_args_stdin PASSED   [ 71%]
pydevd> tests_python/test_pydevcoverage.py::Test::test_pydev_analyse_invalid_files PASSED [ 71%]
pydevd> tests_python/test_pydevcoverage.py::Test::test_pydev_analyse_non_standard_encoding PASSED [ 71%]
pydevd> tests_python/test_pydevcoverage.py::Test::test_pydev_analyze_ok PASSED   [ 72%]
pydevd> tests_python/test_pydevd_api.py::test_pydevd_api_breakpoints SKIPPED (Windows-only test.) [ 72%]
pydevd> tests_python/test_pydevd_filtering.py::test_in_project_roots_prefix_01 PASSED [ 72%]
pydevd> tests_python/test_pydevd_filtering.py::test_in_project_roots_prefix_02 PASSED [ 72%]
pydevd> tests_python/test_pydevd_filtering.py::test_in_project_roots PASSED      [ 72%]
pydevd> tests_python/test_pydevd_filtering.py::test_filtering PASSED             [ 72%]
pydevd> tests_python/test_pydevd_filtering.py::test_glob_matching PASSED         [ 72%]
pydevd> tests_python/test_pydevd_filtering.py::test_rules_to_exclude_filter PASSED [ 72%]
pydevd> tests_python/test_pydevd_io.py::test_io_redirector PASSED                [ 73%]
pydevd> tests_python/test_pydevd_io.py::test_patch_stdin PASSED                  [ 73%]
pydevd> tests_python/test_pydevd_io.py::test_debug_console PASSED                [ 73%]
pydevd> tests_python/test_pydevd_io.py::test_redirect_to_pyd_io_messages_basic PASSED [ 73%]
pydevd> tests_python/test_pydevd_io.py::test_redirect_to_pyd_io_messages_user_change_stdout[stderr] PASSED
pydevd> tests_python/test_pydevd_io.py::test_redirect_to_pyd_io_messages_user_change_stdout[stdout] PASSED
 [ 73%]
pydevd> tests_python/test_resolvers.py::test_dict_resolver PASSED                [ 73%]
pydevd> tests_python/test_resolvers.py::test_dict_resolver_hex PASSED            [ 73%]
pydevd> tests_python/test_resolvers.py::test_object_resolver_simple PASSED       [ 74%]
pydevd> tests_python/test_resolvers.py::test_object_resolver_error PASSED        [ 74%]
pydevd> tests_python/test_resolvers.py::test_object_resolver_hasattr_error PASSED [ 74%]
pydevd> tests_python/test_resolvers.py::test_object_resolver__dict__non_strings PASSED [ 74%]
pydevd> tests_python/test_resolvers.py::test_django_forms_resolver PASSED        [ 74%]
pydevd> tests_python/test_resolvers.py::test_tuple_resolver PASSED               [ 74%]
pydevd> tests_python/test_resolvers.py::test_tuple_resolver_mixed PASSED         [ 74%]
pydevd> tests_python/test_resolvers.py::test_tuple_resolver_ctypes PASSED        [ 74%]
pydevd> tests_python/test_resolvers.py::test_get_child_variables_multiple_levels_dap[300] PASSED [ 75%]
pydevd> tests_python/test_resolvers.py::test_get_child_variables_multiple_levels_dap[2] PASSED [ 75%]
pydevd> tests_python/test_resolvers.py::test_get_child_variables_dict_multiple_levels_dap[300] PASSED [ 75
pydevd> tests_python/test_resolvers.py::test_get_child_variables_dict_multiple_levels_dap[2] PASSED [ 75%]
pydevd> tests_python/test_resolvers.py::test_get_child_variables_multiple_levels_resolver[300] PASSED [ 75
pydevd> tests_python/test_resolvers.py::test_get_child_variables_multiple_levels_resolver[2] PASSED [ 75%]
pydevd> tests_python/test_run.py::test_run PASSED                                [ 75%]
pydevd> tests_python/test_run.py::test_run_on_local_module_without_adding_to_pythonpath PASSED [ 75%]
pydevd> tests_python/test_safe_repr.py::TestSafeRepr::test_collection_types PASSED [ 75%]
pydevd> tests_python/test_safe_repr.py::TestSafeRepr::test_largest_repr PASSED   [ 76%]
pydevd> tests_python/test_safe_repr.py::TestStrings::test_str_small PASSED       [ 76%]
pydevd> tests_python/test_safe_repr.py::TestStrings::test_str_large PASSED       [ 76%]
pydevd> tests_python/test_safe_repr.py::TestStrings::test_str_largest_unchanged PASSED [ 76%]
pydevd> tests_python/test_safe_repr.py::TestStrings::test_str_smallest_changed PASSED [ 76%]
pydevd> tests_python/test_safe_repr.py::TestStrings::test_str_list_largest_unchanged PASSED [ 76%]
pydevd> tests_python/test_safe_repr.py::TestStrings::test_str_list_smallest_changed PASSED [ 76%]
pydevd> tests_python/test_safe_repr.py::TestStrings::test_unicode_small SKIPPED (Py2 specific test) [ 76%]
pydevd> tests_python/test_safe_repr.py::TestStrings::test_unicode_large SKIPPED (Py2 specific test) [ 77%]
pydevd> tests_python/test_safe_repr.py::TestStrings::test_bytes_small PASSED     [ 77%]
pydevd> tests_python/test_safe_repr.py::TestStrings::test_bytes_large PASSED     [ 77%]
pydevd> tests_python/test_safe_repr.py::TestTuples::test_large_flat PASSED       [ 77%]
pydevd> tests_python/test_safe_repr.py::TestTuples::test_large_nested PASSED     [ 77%]
pydevd> tests_python/test_safe_repr.py::TestTuples::test_boundary PASSED         [ 77%]
pydevd> tests_python/test_safe_repr.py::TestTuples::test_nested PASSED           [ 77%]
pydevd> tests_python/test_safe_repr.py::TestLists::test_large_flat PASSED        [ 77%]
pydevd> tests_python/test_safe_repr.py::TestLists::test_large_nested PASSED      [ 78%]
pydevd> tests_python/test_safe_repr.py::TestLists::test_boundary PASSED          [ 78%]
pydevd> tests_python/test_safe_repr.py::TestLists::test_nested PASSED            [ 78%]
pydevd> tests_python/test_safe_repr.py::TestLists::test_directly_recursive PASSED [ 78%]
pydevd> tests_python/test_safe_repr.py::TestLists::test_indirectly_recursive PASSED [ 78%]
pydevd> tests_python/test_safe_repr.py::TestFrozensets::test_large_flat SKIPPED (unsupported) [ 78%]
pydevd> tests_python/test_safe_repr.py::TestFrozensets::test_large_nested SKIPPED (unsupported) [ 78%]
pydevd> tests_python/test_safe_repr.py::TestFrozensets::test_boundary SKIPPED (unsupported) [ 78%]
pydevd> tests_python/test_safe_repr.py::TestFrozensets::test_nested PASSED       [ 79%]
pydevd> tests_python/test_safe_repr.py::TestSets::test_large_flat PASSED         [ 79%]
pydevd> tests_python/test_safe_repr.py::TestSets::test_boundary PASSED           [ 79%]
pydevd> tests_python/test_safe_repr.py::TestSets::test_nested SKIPPED (unsupported) [ 79%]
pydevd> tests_python/test_safe_repr.py::TestSets::test_large_nested SKIPPED (unsupported) [ 79%]
pydevd> tests_python/test_safe_repr.py::TestDicts::test_large_key PASSED         [ 79%]
pydevd> tests_python/test_safe_repr.py::TestDicts::test_large_value PASSED       [ 79%]
pydevd> tests_python/test_safe_repr.py::TestDicts::test_large_both PASSED        [ 79%]
pydevd> tests_python/test_safe_repr.py::TestDicts::test_nested_value PASSED      [ 80%]
pydevd> tests_python/test_safe_repr.py::TestDicts::test_empty PASSED             [ 80%]
pydevd> tests_python/test_safe_repr.py::TestDicts::test_sorted PASSED            [ 80%]
pydevd> tests_python/test_safe_repr.py::TestDicts::test_unsortable_keys PASSED   [ 80%]
pydevd> tests_python/test_safe_repr.py::TestDicts::test_directly_recursive PASSED [ 80%]
pydevd> tests_python/test_safe_repr.py::TestDicts::test_indirectly_recursive PASSED [ 80%]
pydevd> tests_python/test_safe_repr.py::TestOtherPythonTypes::test_range_small PASSED [ 80%]
pydevd> tests_python/test_safe_repr.py::TestOtherPythonTypes::test_range_large_stop_only PASSED [ 80%]
pydevd> tests_python/test_safe_repr.py::TestOtherPythonTypes::test_range_large_with_start PASSED [ 81%]
pydevd> tests_python/test_safe_repr.py::TestUserDefinedObjects::test_broken_repr PASSED [ 81%]
pydevd> tests_python/test_safe_repr.py::TestUserDefinedObjects::test_large PASSED [ 81%]
pydevd> tests_python/test_safe_repr.py::TestUserDefinedObjects::test_inherit_repr PASSED [ 81%]
pydevd> tests_python/test_safe_repr.py::TestUserDefinedObjects::test_custom_repr PASSED [ 81%]
pydevd> tests_python/test_safe_repr.py::TestUserDefinedObjects::test_custom_repr_many_items PASSED [ 81%]
pydevd> tests_python/test_safe_repr.py::TestUserDefinedObjects::test_custom_repr_large_item PASSED [ 81%]
pydevd> tests_python/test_safe_repr.py::TestNumpy::test_int32 PASSED             [ 81%]
pydevd> tests_python/test_safe_repr.py::TestNumpy::test_float32 PASSED           [ 81%]
pydevd> tests_python/test_safe_repr.py::TestNumpy::test_zeros PASSED             [ 82%]
pydevd> tests_python/test_safe_repr.py::test_py3_str_slicing[True-params0] PASSED [ 82%]
pydevd> tests_python/test_safe_repr.py::test_py3_str_slicing[True-params1] PASSED [ 82%]
pydevd> tests_python/test_safe_repr.py::test_py3_str_slicing[True-params2] PASSED [ 82%]
pydevd> tests_python/test_safe_repr.py::test_py3_str_slicing[False-params0] PASSED [ 82%]
pydevd> tests_python/test_safe_repr.py::test_py3_str_slicing[False-params1] PASSED [ 82%]
pydevd> tests_python/test_safe_repr.py::test_py3_str_slicing[False-params2] PASSED [ 82%]
pydevd> tests_python/test_safe_repr.py::test_raw_bytes PASSED                    [ 82%]
pydevd> tests_python/test_safe_repr.py::test_raw_unicode PASSED                  [ 83%]
pydevd> tests_python/test_safe_repr.py::test_no_repr PASSED                      [ 83%]
pydevd> tests_python/test_save_locals.py::TestSetLocals::test_frame_change_in_inner_frame PASSED [ 83%]
pydevd> tests_python/test_save_locals.py::TestSetLocals::test_frame_co_cellvars PASSED [ 83%]
pydevd> tests_python/test_save_locals.py::TestSetLocals::test_frame_co_freevars PASSED [ 83%]
pydevd> tests_python/test_save_locals.py::TestSetLocals::test_frame_simple_change PASSED [ 83%]
pydevd> tests_python/test_save_locals.py::TestSetLocals::test_set_locals_using_save_locals PASSED [ 83%]
pydevd> tests_python/test_schema.py::test_schema PASSED                          [ 83%]
pydevd> tests_python/test_schema.py::test_schema_translation_frame PASSED        [ 84%]
pydevd> tests_python/test_schema.py::test_schema_translation_thread PASSED       [ 84%]
pydevd> tests_python/test_single_notification.py::test_single_notification_1 PASSED [ 84%]
pydevd> tests_python/test_single_notification.py::test_single_notification_2 PASSED [ 84%]
pydevd> tests_python/test_single_notification.py::test_single_notification_3 PASSED [ 84%]
pydevd> tests_python/test_single_notification.py::test_single_notification_4 PASSED [ 84%]
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info PASSED [ 84%]
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_002 PASSED [ 84%
]
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_003 PASSED [ 85%
]
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_004 PASSED [ 85%
]
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_005 PASSED [ 85%
]
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_006 PASSED [ 85%
]
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_007 PASSED [ 85%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_008 PASSED [ 85%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_009 PASSED [ 85%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_011 PASSED [ 85%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_012 PASSED [ 86%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_013 PASSED [ 86%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_014 PASSED [ 86%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_015 PASSED [ 86%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_016 PASSED [ 86%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_017 PASSED [ 86%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_018 PASSED [ 86%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_019 PASSED [ 86%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_020 PASSED [ 87%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_021 PASSED [ 87%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_022 PASSED [ 87%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_023 PASSED [ 87%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_024 PASSED [ 87%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_025 PASSED [ 87%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_026 PASSED [ 87%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_027 PASSED [ 87%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_028 PASSED [ 87%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_029 PASSED [ 88%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_030 PASSED [ 88%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_031 PASSED [ 88%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_032 PASSED [ 88%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_033 PASSED [ 88%
]
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_034 PASSED [ 88%
]
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_035 PASSED [ 88%
]
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_036 PASSED [ 88%
]
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_037 PASSED [ 89%
]
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_038 PASSED [ 89%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_039 PASSED [ 89%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_040 PASSED [ 89%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_041 PASSED [ 89%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_042 PASSED [ 89%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_043 PASSED [ 89%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_044 PASSED [ 89%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_045 PASSED [ 90%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_046 PASSED [ 90%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_047 PASSED [ 90%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_048 PASSED [ 90%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_049 PASSED [ 90%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_050 PASSED [ 90%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_051 PASSED [ 90%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_052 PASSED [ 90%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_053 PASSED [ 91%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_054 PASSED [ 91%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_055 PASSED [ 91%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_056 PASSED [ 91%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_057 PASSED [ 91%
pydevd> tests_python/test_smart_step_into_bytecode.py::test_get_smart_step_into_variant_from_frame_offset
pydevd> tests_python/test_smart_step_into_bytecode.py::test_smart_step_into_bytecode_info_00eq PASSED [ 91
pydevd> tests_python/test_suspended_frames_manager.py::test_suspended_frames_manager PASSED [ 91%]
pydevd> tests_python/test_suspended_frames_manager.py::test_get_child_variables PASSED [ 92%]
pydevd> tests_python/test_timeout_tracker.py::test_timeout PASSED                [ 92%]
pydevd> tests_python/test_timeout_tracker.py::test_timeout_0_time PASSED         [ 92%]
pydevd> tests_python/test_timeout_tracker.py::test_create_interrupt_this_thread_callback PASSED [ 92%]
pydevd> tests_python/test_timeout_tracker.py::test_interrupt_main_thread SKIPPED (Skipping because running
 this test can interrupt the test suite execution.) [ 92%]
pydevd> tests_python/test_tracing_gotchas.py::test_tracing_gotchas PASSED        [ 92%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_handled] PASS
ED [ 92%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_handled10] PA
SSED [ 92%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_handled2] PAS
SED [ 93%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_handled9] PAS
SED [ 93%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_handled_excep
tion] PASSED [ 93%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_handled_excep
tion2] PASSED [ 93%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_handled_excep
tion3] PASSED [ 93%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_handled_excep
tion3a] PASSED [ 93%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_handled_excep
tion4] PASSED [ 93%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_unhandled] PA
SSED [ 93%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_unhandled10]
PASSED [ 93%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_unhandled11]
PASSED [ 94%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_unhandled12]
PASSED [ 94%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_unhandled2] P
ASSED [ 94%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_unhandled3] P
ASSED [ 94%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_unhandled4] P
ASSED [ 94%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_unhandled5] P
ASSED [ 94%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_unhandled6] P
ASSED [ 94%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_unhandled7] P
ASSED [ 94%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_unhandled8] P
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_unhandled9] P
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_unhandled_exc
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[raise_unhandled_exc
eption_not_in_except_clause] PASSED [ 95%]
pydevd> tests_python/test_tracing_on_top_level.py::test_tracing_on_top_level_unhandled[reraise_handled_exc
eption] PASSED [ 95%]
pydevd> tests_python/test_utilities.py::test_expression_to_evaluate PASSED       [ 95%]
pydevd> tests_python/test_utilities.py::test_is_main_thread PASSED               [ 95%]
pydevd> tests_python/test_utilities.py::test_find_thread PASSED                  [ 95%]
pydevd> tests_python/test_utilities.py::test_convert_dap_log_message_to_expression PASSED [ 96%]
pydevd> tests_python/test_utilities.py::test_pydevd_log PASSED                   [ 96%]
pydevd> tests_python/test_utilities.py::test_pydevd_logging_files PASSED         [ 96%]
pydevd> tests_python/test_utilities.py::test_find_main_thread_id PASSED          [ 96%]
pydevd> tests_python/test_utilities.py::test_get_ppid SKIPPED (Windows-only test.) [ 96%]
pydevd> tests_python/test_utilities.py::test_gevent_notify SKIPPED (Gevent not installed.) [ 96%]
pydevd> tests_python/test_utilities.py::test_interrupt_main_thread SKIPPED (Skipping because running this
test can interrupt the test suite execution.) [ 96%]
pydevd> tests_python/test_utilities.py::test_get_smart_step_into_variant_from_frame_offset PASSED [ 96%]
pydevd> tests_python/test_utilities.py::test_threading_hide_pydevd PASSED        [ 97%]
pydevd> tests_python/test_utilities.py::test_import_token_from_module PASSED     [ 97%]
pydevd> tests_runfiles/test_pydevd_property.py::Test::test_property PASSED       [ 97%]
pydevd> tests_runfiles/test_pydevd_property.py::Test::test_property2 PASSED      [ 97%]
pydevd> tests_runfiles/test_pydevd_property.py::Test::test_property3 PASSED      [ 97%]
pydevd> tests_runfiles/test_pydevdio.py::Test::test_it PASSED                    [ 97%]
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test___adjust_python_path_works_for_directories PAS
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test___get_module_from_str PASSED [ 97%]
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test___importify PASSED   [ 98%]
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test___is_valid_py_file PASSED [ 98%]
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test___match PASSED       [ 98%]
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test___unixify PASSED     [ 98%]
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test_finding_a_file_from_file_system PASSED [ 98%]
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test_finding_files_in_dir_from_file_system PASSED [
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test_finding_modules_from_import_strings PASSED [ 9
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test_finding_test_with_non_unique_name PASSED [ 98%
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test_finding_test_with_unique_name_returns_1_test P
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test_finding_tests_from_modules_with_bad_filter_ret
urns_0_tests PASSED [ 99%]
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test_finding_tests_when_no_filter PASSED [ 99%]
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test_finding_tests_with_regex_filters PASSED [ 99%]
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test_matching_tests PASSED [ 99%]
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test_parse_cmdline PASSED [ 99%]
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test_runfile_imports PASSED [ 99%]
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test_suite_used PASSED    [ 99%]
pydevd> tests_runfiles/test_runfiles.py::RunfilesTest::test_xml_rpc_communication PASSED [100%]
pydevd>
pydevd> =================================== FAILURES ===================================
pydevd> _______ test_multiprocessing_simple[_debugger_case_multiprocessing_2.py] _______
pydevd>
pydevd> self = <tests_python.debugger_fixtures.DebuggerRunnerSimple object at 0x10d31ca00>
pydevd> args = ['/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/bin/python3.10', '-u', '/priv
ate/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py', '--qt-support', '--multiprocess', '--cl
ient', ...]
pydevd> writer = <WriterThread(Thread-323, stopped daemon 123145569652736)>
pydevd>
pydevd>     @contextmanager
pydevd>     def run_process(self, args, writer):
pydevd>         process = self.create_process(args, writer)
pydevd>         writer.process = process
pydevd>         stdout = []
pydevd>         stderr = []
pydevd>         finish = [False]
pydevd>         dct_with_stdout_stder = {}
pydevd>         fail_with_message = False
pydevd>
pydevd>         try:
pydevd>             start_in_daemon_thread(read_process, (process.stdout, stdout, sys.stdout, 'stdout', fi
pydevd>             start_in_daemon_thread(read_process, (process.stderr, stderr, sys.stderr, 'stderr', fi
pydevd>
pydevd>             if SHOW_OTHER_DEBUG_INFO:
pydevd>                 print('Both processes started')
pydevd>
pydevd>             # polls can fail (because the process may finish and the thread still not -- so, we gi
pydevd>             # finish successfully).
pydevd>             initial_time = time.time()
pydevd>             shown_intermediate = False
pydevd>             dumped_threads = False
pydevd>
pydevd>             dct_with_stdout_stder['stdout'] = stdout
pydevd>             dct_with_stdout_stder['stderr'] = stderr
pydevd>             try:
pydevd> >               yield dct_with_stdout_stder
pydevd>
pydevd> tests_python/debugger_unittest.py:521:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> self = <tests_python.debugger_fixtures.DebuggerRunnerSimple object at 0x10d31ca00>
pydevd> writer_class = <class 'tests_python.debugger_fixtures.case_setup_multiprocessing.<locals>.WriterTh
pydevd> wait_for_port = True, wait_for_initialization = True, dap = False
pydevd>
pydevd>     @contextmanager
pydevd>     def check_case(self, writer_class, wait_for_port=True, wait_for_initialization=True, dap=False
pydevd>         try:
pydevd>             if callable(writer_class):
pydevd>                 writer = writer_class()
pydevd>             else:
pydevd>                 writer = writer_class
pydevd>             try:
pydevd>                 writer.start()
pydevd>                 if wait_for_port:
pydevd>                     wait_for_condition(lambda: hasattr(writer, 'port'))
pydevd>                 self.writer = writer
pydevd>
pydevd>                 args = self.get_command_line()
pydevd>
pydevd>                 args = self.add_command_line_args(args, dap=dap)
pydevd>
pydevd>                 if SHOW_OTHER_DEBUG_INFO:
pydevd>                     print('executing: %s' % (' '.join(args),))
pydevd>
pydevd>                 with self.run_process(args, writer) as dct_with_stdout_stder:
pydevd>                     try:
pydevd>                         if not wait_for_initialization:
pydevd>                             # The use-case for this is that the debugger can't even start-up in th
pydevd>                             # scenario, as such, sleep a bit so that the output can be collected.
pydevd>                             time.sleep(1)
pydevd>                         elif wait_for_port:
pydevd>                             wait_for_condition(lambda: writer.finished_initialization)
pydevd>                     except TimeoutError:
pydevd>                         sys.stderr.write('Timed out waiting for initialization\n')
pydevd>                         sys.stderr.write('stdout:\n%s\n\nstderr:\n%s\n' % (
pydevd>                             ''.join(dct_with_stdout_stder['stdout']),
pydevd>                             ''.join(dct_with_stdout_stder['stderr']),
pydevd>                         ))
pydevd>                         raise
pydevd>                     finally:
pydevd>                         writer.get_stdout = lambda: ''.join(dct_with_stdout_stder['stdout'])
pydevd>                         writer.get_stderr = lambda: ''.join(dct_with_stdout_stder['stderr'])
pydevd>
pydevd> >                   yield writer
pydevd>
pydevd> tests_python/debugger_unittest.py:464:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> self = <tests_python.debugger_fixtures.case_setup_multiprocessing.<locals>.CaseSetup object at 0x1
pydevd> filename = '_debugger_case_multiprocessing_2.py', kwargs = {}
pydevd> update_command_line_args = <function case_setup_multiprocessing.<locals>.CaseSetup.test_file.<loca
pydevd> writer = <WriterThread(Thread-323, stopped daemon 123145569652736)>
pydevd>
pydevd>     @contextmanager
pydevd>     def test_file(
pydevd>             self,
pydevd>             filename,
pydevd>             **kwargs
pydevd>         ):
pydevd>
pydevd>         def update_command_line_args(writer, args):
pydevd>             ret = debugger_unittest.AbstractWriterThread.update_command_line_args(writer, args)
pydevd>             ret.insert(ret.index('--client'), '--multiprocess')
pydevd>             if self.dap:
pydevd>                 ret.insert(ret.index('--client'), '--debug-mode')
pydevd>                 ret.insert(ret.index('--client'), 'debugpy-dap')
pydevd>                 ret.insert(ret.index('--client'), '--json-dap-http')
pydevd>             return ret
pydevd>
pydevd>         WriterThread.update_command_line_args = update_command_line_args
pydevd>         WriterThread.TEST_FILE = debugger_unittest._get_debugger_test_file(filename)
pydevd>         for key, value in kwargs.items():
pydevd>             assert hasattr(WriterThread, key)
pydevd>             setattr(WriterThread, key, value)
pydevd>
pydevd>         with debugger_runner_simple.check_case(WriterThread) as writer:
pydevd> >           yield writer
pydevd>
pydevd> tests_python/debugger_fixtures.py:460:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> case_setup_multiprocessing = <tests_python.debugger_fixtures.case_setup_multiprocessing.<locals>.C
pydevd> file_to_check = '_debugger_case_multiprocessing_2.py'
pydevd>
pydevd>     @pytest.mark.skipif(not IS_CPYTHON, reason='CPython only test.')
pydevd>     @pytest.mark.parametrize('file_to_check', [
pydevd>         '_debugger_case_multiprocessing_2.py',
pydevd>         '_debugger_case_multiprocessing.py',
pydevd>         '_debugger_case_python_c.py',
pydevd>         '_debugger_case_multiprocessing_pool.py'
pydevd>     ])
pydevd>     def test_multiprocessing_simple(case_setup_multiprocessing, file_to_check):
pydevd>         import threading
pydevd>         from tests_python.debugger_unittest import AbstractWriterThread
pydevd>         with case_setup_multiprocessing.test_file(file_to_check) as writer:
pydevd>             break1_line = writer.get_line_index_with_content('break 1 here')
pydevd>             break2_line = writer.get_line_index_with_content('break 2 here')
pydevd>
pydevd>             writer.write_add_breakpoint(break1_line)
pydevd>             writer.write_add_breakpoint(break2_line)
pydevd>
pydevd>             server_socket = writer.server_socket
pydevd>
pydevd>             class SecondaryProcessWriterThread(AbstractWriterThread):
pydevd>
pydevd>                 TEST_FILE = writer.get_main_filename()
pydevd>                 _sequence = -1
pydevd>
pydevd>             class SecondaryProcessThreadCommunication(threading.Thread):
pydevd>
pydevd>                 def run(self):
pydevd>                     from tests_python.debugger_unittest import ReaderThread
pydevd>                     expected_connections = 1
pydevd>
pydevd>                     for _ in range(expected_connections):
pydevd>                         server_socket.listen(1)
pydevd>                         self.server_socket = server_socket
pydevd>                         new_sock, addr = server_socket.accept()
pydevd>
pydevd>                         reader_thread = ReaderThread(new_sock)
pydevd>                         reader_thread.name = '  *** Multiprocess Reader Thread'
pydevd>                         reader_thread.start()
pydevd>
pydevd>                         writer2 = SecondaryProcessWriterThread()
pydevd>
pydevd>                         writer2.reader_thread = reader_thread
pydevd>                         writer2.sock = new_sock
pydevd>
pydevd>                         writer2.write_version()
pydevd>                         writer2.write_add_breakpoint(break1_line)
pydevd>                         writer2.write_add_breakpoint(break2_line)
pydevd>                         writer2.write_make_initial_run()
pydevd>
pydevd>                     hit = writer2.wait_for_breakpoint_hit()
pydevd>                     writer2.write_run_thread(hit.thread_id)
pydevd>
pydevd>             secondary_process_thread_communication = SecondaryProcessThreadCommunication()
pydevd>             secondary_process_thread_communication.start()
pydevd>             writer.write_make_initial_run()
pydevd>             hit2 = writer.wait_for_breakpoint_hit()
pydevd>             secondary_process_thread_communication.join(10)
pydevd>             if secondary_process_thread_communication.is_alive():
pydevd> >               raise AssertionError('The SecondaryProcessThreadCommunication did not finish')
pydevd> E               AssertionError: The SecondaryProcessThreadCommunication did not finish
pydevd>
pydevd> tests_python/test_debugger.py:2689: AssertionError
pydevd>
pydevd> During handling of the above exception, another exception occurred:
pydevd>
pydevd> case_setup_multiprocessing = <tests_python.debugger_fixtures.case_setup_multiprocessing.<locals>.C
pydevd> file_to_check = '_debugger_case_multiprocessing_2.py'
pydevd>
pydevd>     @pytest.mark.skipif(not IS_CPYTHON, reason='CPython only test.')
pydevd>     @pytest.mark.parametrize('file_to_check', [
pydevd>         '_debugger_case_multiprocessing_2.py',
pydevd>         '_debugger_case_multiprocessing.py',
pydevd>         '_debugger_case_python_c.py',
pydevd>         '_debugger_case_multiprocessing_pool.py'
pydevd>     ])
pydevd>     def test_multiprocessing_simple(case_setup_multiprocessing, file_to_check):
pydevd>         import threading
pydevd>         from tests_python.debugger_unittest import AbstractWriterThread
pydevd> >       with case_setup_multiprocessing.test_file(file_to_check) as writer:
pydevd>
pydevd> tests_python/test_debugger.py:2641:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd> /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/contextlib.py:153: in _
pydevd>     self.gen.throw(typ, value, traceback)
pydevd> tests_python/debugger_fixtures.py:459: in test_file
pydevd>     with debugger_runner_simple.check_case(WriterThread) as writer:
pydevd> /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/contextlib.py:153: in _
pydevd>     self.gen.throw(typ, value, traceback)
pydevd> tests_python/debugger_unittest.py:445: in check_case
pydevd>     with self.run_process(args, writer) as dct_with_stdout_stder:
pydevd> /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/contextlib.py:153: in _
pydevd>     self.gen.throw(typ, value, traceback)
pydevd> tests_python/debugger_unittest.py:606: in run_process
pydevd>     self.fail_with_message(str(e), stdout, stderr, writer)
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> self = <tests_python.debugger_fixtures.DebuggerRunnerSimple object at 0x10d31ca00>
pydevd> msg = 'The SecondaryProcessThreadCommunication did not finish\n\n===========================\nStdo
pydevd> stdout = [], stderr = []
pydevd> writerThread = <WriterThread(Thread-323, stopped daemon 123145569652736)>
pydevd>
pydevd>     def fail_with_message(self, msg, stdout, stderr, writerThread):
pydevd>         log_contents = ''
pydevd>         for f in pydev_log.list_log_files(self.pydevd_debug_file):
pydevd>             if os.path.exists(f):
pydevd>                 with open(f, 'r') as stream:
pydevd>                     log_contents += '\n-------------------- %s ------------------\n\n' % (f,)
pydevd>                     log_contents += stream.read()
pydevd>         msg += ("\n\n===========================\nStdout: \n" + ''.join(stdout) +
pydevd>             "\n\n===========================\nStderr:" + ''.join(stderr) +
pydevd>             "\n\n===========================\nWriter Log:\n" + '\n'.join(getattr(writerThread, 'lo
pydevd>             "\n\n===========================\nLog:" + log_contents)
pydevd>
pydevd>         if IS_JYTHON:
pydevd>             # It seems we have some spurious errors which make Jython tests flaky (on a test run i
pydevd>             # not unusual for one test among all the tests to fail with this error on Jython).
pydevd>             # The usual traceback in this case is:
pydevd>             #
pydevd>             # Traceback (most recent call last):
pydevd>             #   File "/home/travis/build/fabioz/PyDev.Debugger/_pydevd_bundle/pydevd_comm.py", lin
pydevd>             #     line = self._read_line()
pydevd>             #   File "/home/travis/build/fabioz/PyDev.Debugger/_pydevd_bundle/pydevd_comm.py", lin
pydevd>             #     r = self.sock.recv(1024)
pydevd>             #   File "/home/travis/build/fabioz/PyDev.Debugger/_pydevd_bundle/pydevd_comm.py", lin
pydevd>             #     r = self.sock.recv(1024)
pydevd>             #   File "/home/travis/jython/Lib/_socket.py", line 1270, in recv
pydevd>             #     data, _ = self._get_message(bufsize, "recv")
pydevd>             #   File "/home/travis/jython/Lib/_socket.py", line 384, in handle_exception
pydevd>             #     raise _map_exception(jlx)
pydevd>             # error: [Errno -1] Unmapped exception: java.lang.NullPointerException
pydevd>             #
pydevd>             # So, ignore errors in this situation.
pydevd>
pydevd>             if 'error: [Errno -1] Unmapped exception: java.lang.NullPointerException' in msg:
pydevd>                 raise IgnoreFailureError()
pydevd> >       raise AssertionError(msg)
pydevd> E       AssertionError: The SecondaryProcessThreadCommunication did not finish
pydevd> E
pydevd> E       ===========================
pydevd> E       Stdout:
pydevd> E
pydevd> E
pydevd> E       ===========================
pydevd> E       Stderr:
pydevd> E
pydevd> E       ===========================
pydevd> E       Writer Log:
pydevd> E       write: CMD_VERSION: 501 1       1.0     UNIX    ID
pydevd> E       start_socket
pydevd> E       write: CMD_SET_BREAK: 111       3       1       python-line     /private/tmp/nix-build-pyt
pydevd> E       write_add_breakpoint: 1 line: 18 func: None
pydevd> E       write: CMD_SET_BREAK: 111       5       2       python-line     /private/tmp/nix-build-pyt
pydevd> E       write_add_breakpoint: 2 line: 7 func: None
pydevd> E       write: CMD_RUN: 101     7
pydevd> E       write_make_initial_run
pydevd> E       Start: wait_for_breakpoint_hit
pydevd> E       End(1): wait_for_breakpoint_hit: 105    10      <xml><thread id="pid_6758_id_4335523664" s
pydevd> E
pydevd> E       ===========================
pydevd> E       Log:
pydevd> E       -------------------- /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbl
pydevd> E
pydevd> E       0.15s - Using GEVENT_SUPPORT: False
pydevd> E       0.00s - Using GEVENT_SHOW_PAUSED_GREENLETS: False
pydevd> E       0.00s - pydevd __file__: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydev
pydevd> E       0.00s - Using PYDEVD_IPYTHON_COMPATIBLE_DEBUGGING: False
pydevd> E       0.00s - Config: protocol: quoted-line, debug_mode: , preimport:
pydevd> E       0.00s - pydevd: Use libraries filter: False
pydevd> E
pydevd> E       0.00s - IDE_PROJECT_ROOTS []
pydevd> E
pydevd> E       0.00s - Collecting default library roots.
pydevd> E       0.00s - LIBRARY_ROOTS ['/homeless-shelter/.local/lib/python3.10/site-packages', '/nix/stor
pydevd> E
pydevd> E       0.00s - sending cmd (quoted-line) -->     CMD_SET_PROTOCOL
pydevd> E
pydevd> E       0.00s - Apply debug mode: default
pydevd> E       0.00s - Connecting to 127.0.0.1:64962
pydevd> E       0.00s - Connected.
pydevd> E       0.00s - Applying patching to hide pydevd threads (Py3 version).
pydevd> E
pydevd> E       -------------------- /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbl
pydevd> E
pydevd> E       0.15s - Using GEVENT_SUPPORT: False
pydevd> E       0.00s - Using GEVENT_SHOW_PAUSED_GREENLETS: False
pydevd> E       0.00s - pydevd __file__: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydev
pydevd> E       0.00s - Using PYDEVD_IPYTHON_COMPATIBLE_DEBUGGING: False
pydevd> E       0.00s - Config: protocol: quoted-line, debug_mode: , preimport:
pydevd> E       0.00s - pydevd: Use libraries filter: False
pydevd> E
pydevd> E       0.00s - IDE_PROJECT_ROOTS []
pydevd> E
pydevd> E       0.00s - Collecting default library roots.
pydevd> E       0.00s - LIBRARY_ROOTS ['/homeless-shelter/.local/lib/python3.10/site-packages', '/nix/stor
pydevd> E
pydevd> E       0.00s - sending cmd (quoted-line) -->     CMD_SET_PROTOCOL
pydevd> E
pydevd> E       0.00s - Apply debug mode: default
pydevd> E       0.00s - Connecting to 127.0.0.1:64962
pydevd> E       0.00s - Connected.
pydevd> E       0.00s - Applying patching to hide pydevd threads (Py3 version).
pydevd> E       0.00s - debugger: received >>501        1       1.0     UNIX    ID<<
pydevd> E
pydevd> E       0.00s - Received command: CMD_VERSION 501       1       1.0     UNIX    ID
pydevd> E
pydevd> E       0.00s - sending cmd (quoted-line) -->          CMD_VERSION @@BUILD_NUMBER@@
pydevd> E
pydevd> E       0.00s - debugger: received >>111        3       1       python-line     /private/tmp/nix-b
pydevd> E
pydevd> E       0.00s - Received command: CMD_SET_BREAK 111     3       1       python-line     /private/t
pydevd> E
pydevd> E       0.00s - Request for breakpoint in: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - Breakpoint (after path translation) in: /private/tmp/nix-build-python3.10-pydevd-2
pydevd> E       0.00s - Added breakpoint:/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests
pydevd> E
pydevd> E       0.00s - debugger: received >>111        5       2       python-line     /private/tmp/nix-b
pydevd> E
pydevd> E       0.00s - Received command: CMD_SET_BREAK 111     5       2       python-line     /private/t
pydevd> E
pydevd> E       0.00s - Request for breakpoint in: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - Breakpoint (after path translation) in: /private/tmp/nix-build-python3.10-pydevd-2
pydevd> E       0.00s - Added breakpoint:/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests
pydevd> E
pydevd> E       0.00s - debugger: received >>101        7       <<
pydevd> E
pydevd> E       0.00s - Received command: CMD_RUN 101   7
pydevd> E
pydevd> E       0.17s - Successfully Loaded helper lib to set tracing to all threads.
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - Set tracing of frame: <string> - <module>
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.35s - sending cmd (quoted-line) -->    CMD_THREAD_CREATE <xml><thread name="MainThread"
pydevd> E
pydevd> E
pydevd> E       -------------------- /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbl
pydevd> E
pydevd> E       0.14s - Using GEVENT_SUPPORT: False
pydevd> E       0.00s - Using GEVENT_SHOW_PAUSED_GREENLETS: False
pydevd> E       0.00s - pydevd __file__: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydev
pydevd> E       0.00s - Using PYDEVD_IPYTHON_COMPATIBLE_DEBUGGING: False
pydevd> E       0.00s - Initial arguments: (['/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/
pydevd> E       0.00s - Current pid: 6758
pydevd> E       0.00s - Using cython: False
pydevd> E       0.00s - Using frame eval: False
pydevd> E       0.00s - Using gevent mode: False / imported gevent module support: False
pydevd> E       0.00s - Original sys.argv: ['/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/p
pydevd> E       0.00s - Executing file /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_p
pydevd> E       0.00s - arguments: (['/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_py
pydevd> E       0.00s - pydevd: Use libraries filter: False
pydevd> E
pydevd> E       0.00s - IDE_PROJECT_ROOTS []
pydevd> E
pydevd> E       0.00s - Collecting default library roots.
pydevd> E       0.01s - LIBRARY_ROOTS ['/homeless-shelter/.local/lib/python3.10/site-packages', '/nix/stor
pydevd> E
pydevd> E       0.00s - sending cmd (quoted-line) -->     CMD_SET_PROTOCOL
pydevd> E
pydevd> E       0.00s - Apply debug mode: default
pydevd> E       0.00s - Qt support mode: auto
pydevd> E       0.00s - Connecting to 127.0.0.1:64962
pydevd> E       0.00s - Connected.
pydevd> E       0.00s - Applying patching to hide pydevd threads (Py3 version).
pydevd> E       0.00s - debugger: received >>501        1       1.0     UNIX    ID<<
pydevd> E
pydevd> E       0.00s - Received command: CMD_VERSION 501       1       1.0     UNIX    ID
pydevd> E
pydevd> E       0.00s - sending cmd (quoted-line) -->          CMD_VERSION @@BUILD_NUMBER@@
pydevd> E
pydevd> E       0.07s - debugger: received >>111        3       1       python-line     /private/tmp/nix-b
pydevd> E
pydevd> E       0.00s - Received command: CMD_SET_BREAK 111     3       1       python-line     /private/t
pydevd> E
pydevd> E       0.00s - Request for breakpoint in: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - Breakpoint (after path translation) in: /private/tmp/nix-build-python3.10-pydevd-2
pydevd> E       0.00s - Added breakpoint:/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests
pydevd> E
pydevd> E       0.00s - debugger: received >>111        5       2       python-line     /private/tmp/nix-b
pydevd> E
pydevd> E       0.00s - Received command: CMD_SET_BREAK 111     5       2       python-line     /private/t
pydevd> E
pydevd> E       0.00s - Request for breakpoint in: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - Breakpoint (after path translation) in: /private/tmp/nix-build-python3.10-pydevd-2
pydevd> E       0.00s - Added breakpoint:/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests
pydevd> E
pydevd> E       0.00s - debugger: received >>101        7       <<
pydevd> E
pydevd> E       0.00s - Received command: CMD_RUN 101   7
pydevd> E
pydevd> E       0.09s - sending cmd (quoted-line) -->    CMD_THREAD_CREATE <xml><thread name="MainThread"
pydevd> E
pydevd> E       0.00s - Successfully Loaded helper lib to set tracing to all threads.
pydevd> E       0.04s - Patching args: ['/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/bin/p
pydevd> E       0.00s - sending cmd (quoted-line) -->  CMD_PROCESS_CREATED <process/>
pydevd> E
pydevd> E       0.01s - Patching args: ['/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/bin/p
pydevd> E       0.00s - sending cmd (quoted-line) -->  CMD_PROCESS_CREATED <process/>
pydevd> E
pydevd> E       0.00s - PyDB.do_wait_suspend
pydevd> E       name: <module> (line: 18)
pydevd> E        file: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/resources/
pydevd> E        event: line
pydevd> E        arg: None
pydevd> E        step: CMD_STEP_INTO (original step: <Unknown: -1>)
pydevd> E        thread: <_MainThread(MainThread, started 4596266496)>, thread id: pid_6758_id_4335523664,
pydevd> E       0.00s -   Stack: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/
pydevd> E       0.00s -   Stack: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundl
pydevd> E       0.00s -   Stack: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundl
pydevd> E       0.00s -   Stack: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundl
pydevd> E       0.00s -   Stack: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py, _e
pydevd> E       0.00s -   Stack: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py, ru
pydevd> E       0.00s -   Stack: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py, ma
pydevd> E       0.00s -   Stack: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py, <m
pydevd> E       0.00s - sending cmd (quoted-line) -->   CMD_THREAD_SUSPEND <xml><thread id="pid_6758_id_43
pydevd>
pydevd> tests_python/debugger_unittest.py:651: AssertionError
pydevd> ----------------------------- Captured stdout call -----------------------------
pydevd> start_socket
pydevd> Waiting in socket.accept()
pydevd> executing: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/bin/python3.10 -u /private/
pydevd> Logging to: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbld1/pytest-0/test_
pydevd> Both processes started
pydevd> Test Writer Thread Socket: <socket.socket fd=22, family=AddressFamily.AF_INET, type=SocketKind.SOC
pydevd> Test Writer Thread Written CMD_VERSION: 501     1       1.0     UNIX    ID
pydevd> Test Reader Thread Received 501 1       %40%40BUILD_NUMBER%40%40
pydevd>
pydevd> Test Reader Thread Received 501 1       %40%40BUILD_NUMBER%40%40
pydevd> Test Writer Thread Written CMD_SET_BREAK: 111   3       1       python-line     /private/tmp/nix-b
pydevd> Test Writer Thread Written CMD_SET_BREAK: 111   5       2       python-line     /private/tmp/nix-b
pydevd> Test Writer Thread Written CMD_RUN: 101 7
pydevd> Message returned in get_next_message(): 501     1       @@BUILD_NUMBER@@ --  ctx: wait_for_message
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger.
pydevd>
pydevd> Test Reader Thread Received 103 4       <xml><thread name="MainThread" id="pid_6758_id_4335523664"
pydevd>
pydevd> Test Reader Thread Received 103 4       <xml><thread name="MainThread" id="pid_6758_id_4335523664"
pydevd> Message returned in get_next_message(): 103     4       <xml><thread name="MainThread" id="pid_675
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger.
pydevd>
pydevd> Test Reader Thread Received 149 6       <process/>
pydevd>
pydevd> Test Reader Thread Received 149 6       <process/>
pydevd> Message returned in get_next_message(): 149     6       <process/> --  ctx: wait_for_message, aske
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger.
pydevd>
pydevd> Test Reader Thread Received 149 8       <process/>
pydevd>
pydevd> Test Reader Thread Received 149 8       <process/>
pydevd> Message returned in get_next_message(): 149     8       <process/> --  ctx: wait_for_message, aske
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger.
pydevd>
pydevd> Test Reader Thread Received 105 10      <xml><thread id="pid_6758_id_4335523664" stop_reason="111"
pydevd>
pydevd> Test Reader Thread Received 105 10      <xml><thread id="pid_6758_id_4335523664" stop_reason="111"
pydevd> Message returned in get_next_message(): 105     10      <xml><thread id="pid_6758_id_4335523664" s
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger.
pydevd>
pydevd> Test Writer Thread Written CMD_VERSION: 501     1       1.0     UNIX    ID
pydevd> Test Writer Thread Written CMD_SET_BREAK: 111   3       1       python-line     /private/tmp/nix-b
pydevd> Test Writer Thread Written CMD_SET_BREAK: 111   5       2       python-line     /private/tmp/nix-b
pydevd> Test Writer Thread Written CMD_RUN: 101 7
pydevd>   *** Multiprocess Reader Thread Received 501   1       %40%40BUILD_NUMBER%40%40
pydevd>
pydevd> Test Reader Thread Received 501 1       %40%40BUILD_NUMBER%40%40
pydevd> Message returned in get_next_message(): 501     1       @@BUILD_NUMBER@@ --  ctx: wait_for_message
pydevd>
pydevd>   *** Multiprocess Reader Thread Received 103   4       <xml><thread name="MainThread" id="pid_675
pydevd>
pydevd> Test Reader Thread Received 103 4       <xml><thread name="MainThread" id="pid_6759_id_4570354720"
pydevd> Message returned in get_next_message(): 103     4       <xml><thread name="MainThread" id="pid_675
pydevd>
pydevd> ----------------------------- Captured stderr call -----------------------------
pydevd> Ignored message: '501\t1\t@@BUILD_NUMBER@@'
pydevd> Ignored message: '103\t4\t<xml><thread name="MainThread" id="pid_6758_id_4335523664" /></xml>'
pydevd> Ignored message: '149\t6\t<process/>'
pydevd> Ignored message: '149\t8\t<process/>'
pydevd> Ignored message: '501\t1\t@@BUILD_NUMBER@@'
pydevd> Ignored message: '103\t4\t<xml><thread name="MainThread" id="pid_6759_id_4570354720" /></xml>'
pydevd> ***********
pydevd> ***********
pydevd> ***********
pydevd> Traceback (most recent call last):
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unittest
pydevd>     yield dct_with_stdout_stder
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unittest
pydevd>     yield writer
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_fixtures
pydevd>     yield writer
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger.py"
pydevd>     raise AssertionError('The SecondaryProcessThreadCommunication did not finish')
pydevd> AssertionError: The SecondaryProcessThreadCommunication did not finish
pydevd> ***********
pydevd> ***********
pydevd> ***********
pydevd> _____ test_multiprocessing_simple[_debugger_case_multiprocessing_pool.py] ______
pydevd>
pydevd> self = <ReaderThread(Test Reader Thread, stopped daemon 123145569652736)>
pydevd> context_message = 'wait_for_message', timeout = 15
pydevd>
pydevd>     def get_next_message(self, context_message, timeout=None):
pydevd>         if timeout is None:
pydevd>             timeout = self.MESSAGES_TIMEOUT
pydevd>         try:
pydevd> >           msg = self._queue.get(block=True, timeout=timeout)
pydevd>
pydevd> tests_python/debugger_unittest.py:211:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> self = <queue.Queue object at 0x10ce31ae0>, block = True, timeout = 15
pydevd>
pydevd>     def get(self, block=True, timeout=None):
pydevd>         '''Remove and return an item from the queue.
pydevd>
pydevd>         If optional args 'block' is true and 'timeout' is None (the default),
pydevd>         block if necessary until an item is available. If 'timeout' is
pydevd>         a non-negative number, it blocks at most 'timeout' seconds and raises
pydevd>         the Empty exception if no item was available within that time.
pydevd>         Otherwise ('block' is false), return an item if one is immediately
pydevd>         available, else raise the Empty exception ('timeout' is ignored
pydevd>         in that case).
pydevd>         '''
pydevd>         with self.not_empty:
pydevd>             if not block:
pydevd>                 if not self._qsize():
pydevd>                     raise Empty
pydevd>             elif timeout is None:
pydevd>                 while not self._qsize():
pydevd>                     self.not_empty.wait()
pydevd>             elif timeout < 0:
pydevd>                 raise ValueError("'timeout' must be a non-negative number")
pydevd>             else:
pydevd>                 endtime = time() + timeout
pydevd>                 while not self._qsize():
pydevd>                     remaining = endtime - time()
pydevd>                     if remaining <= 0.0:
pydevd> >                       raise Empty
pydevd> E                       _queue.Empty
pydevd>
pydevd> /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/queue.py:179: Empty
pydevd>
pydevd> During handling of the above exception, another exception occurred:
pydevd>
pydevd> self = <tests_python.debugger_fixtures.DebuggerRunnerSimple object at 0x10ce31990>
pydevd> args = ['/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/bin/python3.10', '-u', '/priv
pydevd> writer = <WriterThread(Thread-344, stopped daemon 123145620021248)>
pydevd>
pydevd>     @contextmanager
pydevd>     def run_process(self, args, writer):
pydevd>         process = self.create_process(args, writer)
pydevd>         writer.process = process
pydevd>         stdout = []
pydevd>         stderr = []
pydevd>         finish = [False]
pydevd>         dct_with_stdout_stder = {}
pydevd>         fail_with_message = False
pydevd>
pydevd>         try:
pydevd>             start_in_daemon_thread(read_process, (process.stdout, stdout, sys.stdout, 'stdout', fi
pydevd>             start_in_daemon_thread(read_process, (process.stderr, stderr, sys.stderr, 'stderr', fi
pydevd>
pydevd>             if SHOW_OTHER_DEBUG_INFO:
pydevd>                 print('Both processes started')
pydevd>
pydevd>             # polls can fail (because the process may finish and the thread still not -- so, we gi
pydevd>             # finish successfully).
pydevd>             initial_time = time.time()
pydevd>             shown_intermediate = False
pydevd>             dumped_threads = False
pydevd>
pydevd>             dct_with_stdout_stder['stdout'] = stdout
pydevd>             dct_with_stdout_stder['stderr'] = stderr
pydevd>             try:
pydevd> >               yield dct_with_stdout_stder
pydevd>
pydevd> tests_python/debugger_unittest.py:521:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> self = <tests_python.debugger_fixtures.DebuggerRunnerSimple object at 0x10ce31990>
pydevd> writer_class = <class 'tests_python.debugger_fixtures.case_setup_multiprocessing.<locals>.WriterTh
pydevd> wait_for_port = True, wait_for_initialization = True, dap = False
pydevd>
pydevd>     @contextmanager
pydevd>     def check_case(self, writer_class, wait_for_port=True, wait_for_initialization=True, dap=False
pydevd>         try:
pydevd>             if callable(writer_class):
pydevd>                 writer = writer_class()
pydevd>             else:
pydevd>                 writer = writer_class
pydevd>             try:
pydevd>                 writer.start()
pydevd>                 if wait_for_port:
pydevd>                     wait_for_condition(lambda: hasattr(writer, 'port'))
pydevd>                 self.writer = writer
pydevd>
pydevd>                 args = self.get_command_line()
pydevd>
pydevd>                 args = self.add_command_line_args(args, dap=dap)
pydevd>
pydevd>                 if SHOW_OTHER_DEBUG_INFO:
pydevd>                     print('executing: %s' % (' '.join(args),))
pydevd>
pydevd>                 with self.run_process(args, writer) as dct_with_stdout_stder:
pydevd>                     try:
pydevd>                         if not wait_for_initialization:
pydevd>                             # The use-case for this is that the debugger can't even start-up in th
pydevd>                             # scenario, as such, sleep a bit so that the output can be collected.
pydevd>                             time.sleep(1)
pydevd>                         elif wait_for_port:
pydevd>                             wait_for_condition(lambda: writer.finished_initialization)
pydevd>                     except TimeoutError:
pydevd>                         sys.stderr.write('Timed out waiting for initialization\n')
pydevd>                         sys.stderr.write('stdout:\n%s\n\nstderr:\n%s\n' % (
pydevd>                             ''.join(dct_with_stdout_stder['stdout']),
pydevd>                             ''.join(dct_with_stdout_stder['stderr']),
pydevd>                         ))
pydevd>                         raise
pydevd>                     finally:
pydevd>                         writer.get_stdout = lambda: ''.join(dct_with_stdout_stder['stdout'])
pydevd>                         writer.get_stderr = lambda: ''.join(dct_with_stdout_stder['stderr'])
pydevd>
pydevd> >                   yield writer
pydevd>
pydevd> tests_python/debugger_unittest.py:464:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> self = <tests_python.debugger_fixtures.case_setup_multiprocessing.<locals>.CaseSetup object at 0x1
pydevd> filename = '_debugger_case_multiprocessing_pool.py', kwargs = {}
pydevd> update_command_line_args = <function case_setup_multiprocessing.<locals>.CaseSetup.test_file.<loca
pydevd> writer = <WriterThread(Thread-344, stopped daemon 123145620021248)>
pydevd>
pydevd>     @contextmanager
pydevd>     def test_file(
pydevd>             self,
pydevd>             filename,
pydevd>             **kwargs
pydevd>         ):
pydevd>
pydevd>         def update_command_line_args(writer, args):
pydevd>             ret = debugger_unittest.AbstractWriterThread.update_command_line_args(writer, args)
pydevd>             ret.insert(ret.index('--client'), '--multiprocess')
pydevd>             if self.dap:
pydevd>                 ret.insert(ret.index('--client'), '--debug-mode')
pydevd>                 ret.insert(ret.index('--client'), 'debugpy-dap')
pydevd>                 ret.insert(ret.index('--client'), '--json-dap-http')
pydevd>             return ret
pydevd>
pydevd>         WriterThread.update_command_line_args = update_command_line_args
pydevd>         WriterThread.TEST_FILE = debugger_unittest._get_debugger_test_file(filename)
pydevd>         for key, value in kwargs.items():
pydevd>             assert hasattr(WriterThread, key)
pydevd>             setattr(WriterThread, key, value)
pydevd>
pydevd>         with debugger_runner_simple.check_case(WriterThread) as writer:
pydevd> >           yield writer
pydevd>
pydevd> tests_python/debugger_fixtures.py:460:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> case_setup_multiprocessing = <tests_python.debugger_fixtures.case_setup_multiprocessing.<locals>.C
pydevd> file_to_check = '_debugger_case_multiprocessing_pool.py'
pydevd>
pydevd>     @pytest.mark.skipif(not IS_CPYTHON, reason='CPython only test.')
pydevd>     @pytest.mark.parametrize('file_to_check', [
pydevd>         '_debugger_case_multiprocessing_2.py',
pydevd>         '_debugger_case_multiprocessing.py',
pydevd>         '_debugger_case_python_c.py',
pydevd>         '_debugger_case_multiprocessing_pool.py'
pydevd>     ])
pydevd>     def test_multiprocessing_simple(case_setup_multiprocessing, file_to_check):
pydevd>         import threading
pydevd>         from tests_python.debugger_unittest import AbstractWriterThread
pydevd>         with case_setup_multiprocessing.test_file(file_to_check) as writer:
pydevd>             break1_line = writer.get_line_index_with_content('break 1 here')
pydevd>             break2_line = writer.get_line_index_with_content('break 2 here')
pydevd>
pydevd>             writer.write_add_breakpoint(break1_line)
pydevd>             writer.write_add_breakpoint(break2_line)
pydevd>
pydevd>             server_socket = writer.server_socket
pydevd>
pydevd>             class SecondaryProcessWriterThread(AbstractWriterThread):
pydevd>
pydevd>                 TEST_FILE = writer.get_main_filename()
pydevd>                 _sequence = -1
pydevd>
pydevd>             class SecondaryProcessThreadCommunication(threading.Thread):
pydevd>
pydevd>                 def run(self):
pydevd>                     from tests_python.debugger_unittest import ReaderThread
pydevd>                     expected_connections = 1
pydevd>
pydevd>                     for _ in range(expected_connections):
pydevd>                         server_socket.listen(1)
pydevd>                         self.server_socket = server_socket
pydevd>                         new_sock, addr = server_socket.accept()
pydevd>
pydevd>                         reader_thread = ReaderThread(new_sock)
pydevd>                         reader_thread.name = '  *** Multiprocess Reader Thread'
pydevd>                         reader_thread.start()
pydevd>
pydevd>                         writer2 = SecondaryProcessWriterThread()
pydevd>
pydevd>                         writer2.reader_thread = reader_thread
pydevd>                         writer2.sock = new_sock
pydevd>
pydevd>                         writer2.write_version()
pydevd>                         writer2.write_add_breakpoint(break1_line)
pydevd>                         writer2.write_add_breakpoint(break2_line)
pydevd>                         writer2.write_make_initial_run()
pydevd>
pydevd>                     hit = writer2.wait_for_breakpoint_hit()
pydevd>                     writer2.write_run_thread(hit.thread_id)
pydevd>
pydevd>             secondary_process_thread_communication = SecondaryProcessThreadCommunication()
pydevd>             secondary_process_thread_communication.start()
pydevd>             writer.write_make_initial_run()
pydevd> >           hit2 = writer.wait_for_breakpoint_hit()
pydevd>
pydevd> tests_python/test_debugger.py:2686:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> self = <WriterThread(Thread-344, stopped daemon 123145620021248)>
pydevd> reason = (111,), timeout = None, kwargs = {}, line = None, file = None
pydevd> name = None
pydevd> accept_message = <function AbstractWriterThread.wait_for_breakpoint_hit.<locals>.accept_message at
pydevd>
pydevd>     def wait_for_breakpoint_hit(self, reason=REASON_STOP_ON_BREAKPOINT, timeout=None, **kwargs):
pydevd>         '''
pydevd>         108 is over
pydevd>         109 is return
pydevd>         111 is breakpoint
pydevd>
pydevd>         :param reason: may be the actual reason (int or string) or a list of reasons.
pydevd>         '''
pydevd>         # note: those must be passed in kwargs.
pydevd>         line = kwargs.get('line')
pydevd>         file = kwargs.get('file')
pydevd>         name = kwargs.get('name')
pydevd>
pydevd>         self.log.append('Start: wait_for_breakpoint_hit')
pydevd>         # wait for hit breakpoint
pydevd>         if not isinstance(reason, (list, tuple)):
pydevd>             reason = (reason,)
pydevd>
pydevd>         def accept_message(last):
pydevd>             for r in reason:
pydevd>                 if ('stop_reason="%s"' % (r,)) in last:
pydevd>                     return True
pydevd>
pydevd>             return False
pydevd>
pydevd> >       msg = self.wait_for_message(accept_message, timeout=timeout)
pydevd>
pydevd> tests_python/debugger_unittest.py:998:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> self = <WriterThread(Thread-344, stopped daemon 123145620021248)>
pydevd> accept_message = <function AbstractWriterThread.wait_for_breakpoint_hit.<locals>.accept_message at
pydevd> unquote_msg = True, expect_xml = True, timeout = None, double_unquote = True
pydevd>
pydevd>     def wait_for_message(self, accept_message, unquote_msg=True, expect_xml=True, timeout=None, do
pydevd>         if isinstance(accept_message, (str, int)):
pydevd>             msg_starts_with = '%s\t' % (accept_message,)
pydevd>
pydevd>             def accept_message(msg):
pydevd>                 return msg.startswith(msg_starts_with)
pydevd>
pydevd>         import untangle
pydevd>         from io import StringIO
pydevd>         prev = None
pydevd>         while True:
pydevd> >           last = self.get_next_message('wait_for_message', timeout=timeout)
pydevd>
pydevd> tests_python/debugger_unittest.py:1348:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> self = <WriterThread(Thread-344, stopped daemon 123145620021248)>
pydevd> context_message = 'wait_for_message', timeout = None
pydevd>
pydevd>     def get_next_message(self, context_message, timeout=None):
pydevd> >       return self.reader_thread.get_next_message(context_message, timeout=timeout)
pydevd>
pydevd> tests_python/debugger_unittest.py:840:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> self = <ReaderThread(Test Reader Thread, stopped daemon 123145569652736)>
pydevd> context_message = 'wait_for_message', timeout = 15
pydevd>
pydevd>     def get_next_message(self, context_message, timeout=None):
pydevd>         if timeout is None:
pydevd>             timeout = self.MESSAGES_TIMEOUT
pydevd>         try:
pydevd>             msg = self._queue.get(block=True, timeout=timeout)
pydevd>             self.on_message_found(msg)
pydevd>         except:
pydevd> >           raise TimeoutError('No message was written in %s seconds. Error message:\n%s' % (timeo
pydevd> E           TimeoutError: No message was written in 15 seconds. Error message:
pydevd> E           wait_for_message
pydevd>
pydevd> tests_python/debugger_unittest.py:214: TimeoutError
pydevd>
pydevd> During handling of the above exception, another exception occurred:
pydevd>
pydevd> case_setup_multiprocessing = <tests_python.debugger_fixtures.case_setup_multiprocessing.<locals>.C
pydevd> file_to_check = '_debugger_case_multiprocessing_pool.py'
pydevd>
pydevd>     @pytest.mark.skipif(not IS_CPYTHON, reason='CPython only test.')
pydevd>     @pytest.mark.parametrize('file_to_check', [
pydevd>         '_debugger_case_multiprocessing_2.py',
pydevd>         '_debugger_case_multiprocessing.py',
pydevd>         '_debugger_case_python_c.py',
pydevd>         '_debugger_case_multiprocessing_pool.py'
pydevd>     ])
pydevd>     def test_multiprocessing_simple(case_setup_multiprocessing, file_to_check):
pydevd>         import threading
pydevd>         from tests_python.debugger_unittest import AbstractWriterThread
pydevd> >       with case_setup_multiprocessing.test_file(file_to_check) as writer:
pydevd>
pydevd> tests_python/test_debugger.py:2641:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd> /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/contextlib.py:153: in _
pydevd>     self.gen.throw(typ, value, traceback)
pydevd> tests_python/debugger_fixtures.py:459: in test_file
pydevd>     with debugger_runner_simple.check_case(WriterThread) as writer:
pydevd> /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/contextlib.py:153: in _
pydevd>     self.gen.throw(typ, value, traceback)
pydevd> tests_python/debugger_unittest.py:445: in check_case
pydevd>     with self.run_process(args, writer) as dct_with_stdout_stder:
pydevd> /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/contextlib.py:153: in _
pydevd>     self.gen.throw(typ, value, traceback)
pydevd> tests_python/debugger_unittest.py:603: in run_process
pydevd>     self.fail_with_message(msg, stdout, stderr, writer)
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> self = <tests_python.debugger_fixtures.DebuggerRunnerSimple object at 0x10ce31990>
pydevd> msg = 'TimeoutError\n\n===========================\nStdout: \n\n\n===========================\nStd
pydevd> stdout = []
pydevd> stderr = ['===============================================================================\n', 'Th
pydevd> writerThread = <WriterThread(Thread-344, stopped daemon 123145620021248)>
pydevd>
pydevd>     def fail_with_message(self, msg, stdout, stderr, writerThread):
pydevd>         log_contents = ''
pydevd>         for f in pydev_log.list_log_files(self.pydevd_debug_file):
pydevd>             if os.path.exists(f):
pydevd>                 with open(f, 'r') as stream:
pydevd>                     log_contents += '\n-------------------- %s ------------------\n\n' % (f,)
pydevd>                     log_contents += stream.read()
pydevd>         msg += ("\n\n===========================\nStdout: \n" + ''.join(stdout) +
pydevd>             "\n\n===========================\nStderr:" + ''.join(stderr) +
pydevd>             "\n\n===========================\nWriter Log:\n" + '\n'.join(getattr(writerThread, 'lo
pydevd>             "\n\n===========================\nLog:" + log_contents)
pydevd>
pydevd>         if IS_JYTHON:
pydevd>             # It seems we have some spurious errors which make Jython tests flaky (on a test run i
pydevd>             # not unusual for one test among all the tests to fail with this error on Jython).
pydevd>             # The usual traceback in this case is:
pydevd>             #
pydevd>             # Traceback (most recent call last):
pydevd>             #   File "/home/travis/build/fabioz/PyDev.Debugger/_pydevd_bundle/pydevd_comm.py", lin
pydevd>             #     line = self._read_line()
pydevd>             #   File "/home/travis/build/fabioz/PyDev.Debugger/_pydevd_bundle/pydevd_comm.py", lin
pydevd>             #     r = self.sock.recv(1024)
pydevd>             #   File "/home/travis/build/fabioz/PyDev.Debugger/_pydevd_bundle/pydevd_comm.py", lin
pydevd>             #     r = self.sock.recv(1024)
pydevd>             #   File "/home/travis/jython/Lib/_socket.py", line 1270, in recv
pydevd>             #     data, _ = self._get_message(bufsize, "recv")
pydevd>             #   File "/home/travis/jython/Lib/_socket.py", line 384, in handle_exception
pydevd>             #     raise _map_exception(jlx)
pydevd>             # error: [Errno -1] Unmapped exception: java.lang.NullPointerException
pydevd>             #
pydevd>             # So, ignore errors in this situation.
pydevd>
pydevd>             if 'error: [Errno -1] Unmapped exception: java.lang.NullPointerException' in msg:
pydevd>                 raise IgnoreFailureError()
pydevd> >       raise AssertionError(msg)
pydevd> E       AssertionError: TimeoutError
pydevd> E
pydevd> E       ===========================
pydevd> E       Stdout:
pydevd> E
pydevd> E
pydevd> E       ===========================
pydevd> E       Stderr:===============================================================================
pydevd> E       Threads running
pydevd> E       ================================= Thread Dump =================================
pydevd> E
pydevd> E       -------------------------------------------------------------------------------
pydevd> E        Thread Thread-8 (_handle_results)  (daemon: True, pydevd thread: False)
pydevd> E
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydev_bundle/pydev_mon
pydevd> E          ret = self.original_func(*self.args, **self.kwargs)
pydevd> E          self: <multiprocessing.connection.Connection object at 0x109c2ce50>
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self._bootstrap_inner()
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self.run()
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self._target(*self._args, **self._kwargs)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> E          task = get()
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> E          buf = self._recv_bytes()
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> E          buf = self._recv(4)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> E          chunk = read(handle, remaining)
pydevd> E
pydevd> E       -------------------------------------------------------------------------------
pydevd> E        Thread Thread-7 (_handle_tasks)  (daemon: True, pydevd thread: False)
pydevd> E
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydev_bundle/pydev_mon
pydevd> E          ret = self.original_func(*self.args, **self.kwargs)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self._bootstrap_inner()
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self.run()
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self._target(*self._args, **self._kwargs)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> E          for taskseq, set_length in iter(taskqueue.get, None):
pydevd> E
pydevd> E       -------------------------------------------------------------------------------
pydevd> E        Thread Thread-6 (_handle_workers)  (daemon: True, pydevd thread: False)
pydevd> E
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydev_bundle/pydev_mon
pydevd> E          ret = self.original_func(*self.args, **self.kwargs)
pydevd> E          self: <selectors.PollSelector object at 0x109c2ea40>
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self._bootstrap_inner()
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self.run()
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self._target(*self._args, **self._kwargs)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> E          cls._wait_for_updates(current_sentinels, change_notifier)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> E          wait(sentinels, timeout=timeout)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> E          ready = selector.select(timeout)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/selector
pydevd> E          fd_event_list = self._selector.poll(timeout)
pydevd> E
pydevd> E       -------------------------------------------------------------------------------
pydevd> E        Thread pydevd.CheckAliveThread  (daemon: False, pydevd thread: True)
pydevd> E
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydev_bundle/pydev_mon
pydevd> E          ret = self.original_func(*self.args, **self.kwargs)
pydevd> E          self: <Condition(<unlocked _thread.lock object at 0x109b961c0>, 1)>
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self._bootstrap_inner()
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self.run()
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_d
pydevd> E          self._on_run()
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py", line 261, i
pydevd> E          self._wait_event.wait(0.3)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          signaled = self._cond.wait(timeout)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          gotit = waiter.acquire(True, timeout)
pydevd> E
pydevd> E       -------------------------------------------------------------------------------
pydevd> E        Thread pydevd.CommandThread  (daemon: True, pydevd thread: True)
pydevd> E
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydev_bundle/pydev_mon
pydevd> E          ret = self.original_func(*self.args, **self.kwargs)
pydevd> E          self: <Condition(<unlocked _thread.lock object at 0x109b7a380>, 1)>
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self._bootstrap_inner()
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self.run()
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_d
pydevd> E          self._on_run()
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py", line 215, i
pydevd> E          self._py_db_command_thread_event.wait(0.3)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          signaled = self._cond.wait(timeout)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          gotit = waiter.acquire(True, timeout)
pydevd> E
pydevd> E       -------------------------------------------------------------------------------
pydevd> E        Thread pydevd.Reader  (daemon: True, pydevd thread: True)
pydevd> E
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self._bootstrap_inner()
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self.run()
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_d
pydevd> E          self._on_run()
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_c
pydevd> E          self.process_command(cmd_id, int(args[1]), args[2])
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_c
pydevd> E          self.process_net_command(self.py_db, cmd_id, seq, text)
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_p
pydevd> E          cmd = on_command(py_db, cmd_id, seq, text)
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_p
pydevd> E          pydevd_utils.dump_threads()
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_u
pydevd> E          for i, (filename, lineno, name, line) in enumerate(traceback.extract_stack(frame)):
pydevd> E
pydevd> E       -------------------------------------------------------------------------------
pydevd> E        Thread pydevd.Writer  (daemon: True, pydevd thread: True)
pydevd> E
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self._bootstrap_inner()
pydevd> E          self: <Condition(<unlocked _thread.lock object at 0x109b7bfc0>, 1)>
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          self.run()
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_d
pydevd> E          self._on_run()
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_c
pydevd> E          cmd = self._cmd_queue.get(True, 0.1)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/queue.py
pydevd> E          self.not_empty.wait(remaining)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          gotit = waiter.acquire(True, timeout)
pydevd> E
pydevd> E       -------------------------------------------------------------------------------
pydevd> E        Thread MainThread  (daemon: False, pydevd thread: False)
pydevd> E
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py", line 3489,
pydevd> E          main()
pydevd> E          self: <Condition(<unlocked _thread.lock object at 0x109c5aec0>, 1)>
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py", line 3482,
pydevd> E          globals = debugger.run(setup['file'], None, None, is_module)
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py", line 2510,
pydevd> E          return self._exec(is_module, entry_point_fn, module_name, file, globals, locals)
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py", line 2517,
pydevd> E          globals = pydevd_runpy.run_path(file, globals, '__main__')
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_r
pydevd> E          return _run_module_code(code, init_globals, run_name,
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_r
pydevd> E          _run_code(code, mod_globals, init_globals,
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_r
pydevd> E          exec(code, run_globals)
pydevd> E        File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/resources/
pydevd> E          pool.map(call, ['1', '2', '3'])
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> E          return self._map_async(func, iterable, mapstar, chunksize).get()
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> E          self.wait(timeout)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> E          self._event.wait(timeout)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          signaled = self._cond.wait(timeout)
pydevd> E        File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> E          waiter.acquire()
pydevd> E
pydevd> E
pydevd> E
pydevd> E       ===========================
pydevd> E       Writer Log:
pydevd> E       write: CMD_VERSION: 501 1       1.0     UNIX    ID
pydevd> E       start_socket
pydevd> E       write: CMD_SET_BREAK: 111       3       1       python-line     /private/tmp/nix-build-pyt
pydevd> E       write_add_breakpoint: 1 line: 8 func: None
pydevd> E       write: CMD_SET_BREAK: 111       5       2       python-line     /private/tmp/nix-build-pyt
pydevd> E       write_add_breakpoint: 2 line: 17 func: None
pydevd> E       write: CMD_RUN: 101     7
pydevd> E       write_make_initial_run
pydevd> E       Start: wait_for_breakpoint_hit
pydevd> E       write: CMD_THREAD_DUMP_TO_STDERR: 153   9
pydevd> E
pydevd> E       ===========================
pydevd> E       Log:
pydevd> E       -------------------- /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbl
pydevd> E
pydevd> E       0.15s - Using GEVENT_SUPPORT: False
pydevd> E       0.00s - Using GEVENT_SHOW_PAUSED_GREENLETS: False
pydevd> E       0.00s - pydevd __file__: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydev
pydevd> E       0.00s - Using PYDEVD_IPYTHON_COMPATIBLE_DEBUGGING: False
pydevd> E       0.00s - Config: protocol: quoted-line, debug_mode: , preimport:
pydevd> E       0.00s - pydevd: Use libraries filter: False
pydevd> E
pydevd> E       0.00s - IDE_PROJECT_ROOTS []
pydevd> E
pydevd> E       0.00s - Collecting default library roots.
pydevd> E       0.00s - LIBRARY_ROOTS ['/homeless-shelter/.local/lib/python3.10/site-packages', '/nix/stor
pydevd> E
pydevd> E       0.00s - sending cmd (quoted-line) -->     CMD_SET_PROTOCOL
pydevd> E
pydevd> E       0.00s - Apply debug mode: default
pydevd> E       0.00s - Connecting to 127.0.0.1:65043
pydevd> E       0.00s - Connected.
pydevd> E       0.00s - Applying patching to hide pydevd threads (Py3 version).
pydevd> E
pydevd> E       -------------------- /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbl
pydevd> E
pydevd> E       0.15s - Using GEVENT_SUPPORT: False
pydevd> E       0.00s - Using GEVENT_SHOW_PAUSED_GREENLETS: False
pydevd> E       0.00s - pydevd __file__: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydev
pydevd> E       0.00s - Using PYDEVD_IPYTHON_COMPATIBLE_DEBUGGING: False
pydevd> E       0.00s - Config: protocol: quoted-line, debug_mode: , preimport:
pydevd> E       0.00s - pydevd: Use libraries filter: False
pydevd> E
pydevd> E       0.00s - IDE_PROJECT_ROOTS []
pydevd> E
pydevd> E       0.00s - Collecting default library roots.
pydevd> E       0.00s - LIBRARY_ROOTS ['/homeless-shelter/.local/lib/python3.10/site-packages', '/nix/stor
pydevd> E
pydevd> E       0.00s - sending cmd (quoted-line) -->     CMD_SET_PROTOCOL
pydevd> E
pydevd> E       0.00s - Apply debug mode: default
pydevd> E       0.00s - Connecting to 127.0.0.1:65043
pydevd> E       0.00s - Connected.
pydevd> E       0.00s - Applying patching to hide pydevd threads (Py3 version).
pydevd> E       0.00s - debugger: received >>501        1       1.0     UNIX    ID<<
pydevd> E
pydevd> E       0.00s - Received command: CMD_VERSION 501       1       1.0     UNIX    ID
pydevd> E
pydevd> E       0.00s - sending cmd (quoted-line) -->          CMD_VERSION @@BUILD_NUMBER@@
pydevd> E
pydevd> E       0.00s - debugger: received >>111        3       1       python-line     /private/tmp/nix-b
pydevd> E
pydevd> E       0.00s - Received command: CMD_SET_BREAK 111     3       1       python-line     /private/t
pydevd> E
pydevd> E       0.00s - Request for breakpoint in: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - Breakpoint (after path translation) in: /private/tmp/nix-build-python3.10-pydevd-2
.9.6.drv-0/source/tests_python/resources/_debugger_case_multiprocessing_pool.py line: 8
pydevd> E       0.00s - Added breakpoint:/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests
_python/resources/_debugger_case_multiprocessing_pool.py - line:8 - func_name:None
pydevd> E
pydevd> E       0.00s - debugger: received >>111        5       2       python-line     /private/tmp/nix-b
uild-python3.10-pydevd-2.9.6.drv-0/source/tests_python/resources/_debugger_case_multiprocessing_pool.py 1N
one     None    None<<
pydevd> E
pydevd> E       0.00s - Received command: CMD_SET_BREAK 111     5       2       python-line     /private/t
mp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/resources/_debugger_case_multiprocessing_po
pydevd> E
pydevd> E       0.00s - Request for breakpoint in: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - Breakpoint (after path translation) in: /private/tmp/nix-build-python3.10-pydevd-2
pydevd> E       0.00s - Added breakpoint:/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests
pydevd> E
pydevd> E       0.00s - debugger: received >>101        7       <<
pydevd> E
pydevd> E       0.00s - Received command: CMD_RUN 101   7
pydevd> E
pydevd> E       0.15s - Successfully Loaded helper lib to set tracing to all threads.
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.1
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - Set tracing of frame: <string> - <module>
pydevd> E       0.00s - SKIP set tracing of frame: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.37s - sending cmd (quoted-line) -->    CMD_THREAD_CREATE <xml><thread name="MainThread"
pydevd> E
pydevd> E
pydevd> E       -------------------- /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbl
pydevd> E
pydevd> E       0.13s - Using GEVENT_SUPPORT: False
pydevd> E       0.00s - Using GEVENT_SHOW_PAUSED_GREENLETS: False
pydevd> E       0.00s - pydevd __file__: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydev
pydevd> E       0.00s - Using PYDEVD_IPYTHON_COMPATIBLE_DEBUGGING: False
pydevd> E       0.00s - Initial arguments: (['/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/
pydevd> E       0.00s - Current pid: 6801
pydevd> E       0.00s - Using cython: False
pydevd> E       0.00s - Using frame eval: False
pydevd> E       0.00s - Using gevent mode: False / imported gevent module support: False
pydevd> E       0.00s - Original sys.argv: ['/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/p
pydevd> E       0.00s - Executing file /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_p
pydevd> E       0.00s - arguments: (['/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_py
pydevd> E       0.00s - pydevd: Use libraries filter: False
pydevd> E
pydevd> E       0.00s - IDE_PROJECT_ROOTS []
pydevd> E
pydevd> E       0.00s - Collecting default library roots.
pydevd> E       0.00s - LIBRARY_ROOTS ['/homeless-shelter/.local/lib/python3.10/site-packages', '/nix/stor
pydevd> E
pydevd> E       0.00s - sending cmd (quoted-line) -->     CMD_SET_PROTOCOL
pydevd> E
pydevd> E       0.00s - Apply debug mode: default
pydevd> E       0.00s - Qt support mode: auto
pydevd> E       0.00s - Connecting to 127.0.0.1:65043
pydevd> E       0.00s - Connected.
pydevd> E       0.00s - Applying patching to hide pydevd threads (Py3 version).
pydevd> E       0.00s - debugger: received >>501        1       1.0     UNIX    ID<<
pydevd> E
pydevd> E       0.00s - Received command: CMD_VERSION 501       1       1.0     UNIX    ID
pydevd> E
pydevd> E       0.00s - sending cmd (quoted-line) -->          CMD_VERSION @@BUILD_NUMBER@@
pydevd> E
pydevd> E       0.01s - debugger: received >>111        3       1       python-line     /private/tmp/nix-b
pydevd> E
pydevd> E       0.00s - Received command: CMD_SET_BREAK 111     3       1       python-line     /private/t
pydevd> E
pydevd> E       0.00s - Request for breakpoint in: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - Breakpoint (after path translation) in: /private/tmp/nix-build-python3.10-pydevd-2
pydevd> E       0.00s - Added breakpoint:/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests
pydevd> E
pydevd> E       0.00s - debugger: received >>111        5       2       python-line     /private/tmp/nix-b
pydevd> E
pydevd> E       0.00s - Received command: CMD_SET_BREAK 111     5       2       python-line     /private/t
pydevd> E
pydevd> E       0.00s - Request for breakpoint in: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/so
pydevd> E       0.00s - Breakpoint (after path translation) in: /private/tmp/nix-build-python3.10-pydevd-2
pydevd> E       0.00s - Added breakpoint:/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests
pydevd> E
pydevd> E       0.00s - debugger: received >>101        7       <<
pydevd> E
pydevd> E       0.00s - Received command: CMD_RUN 101   7
pydevd> E
pydevd> E       0.16s - sending cmd (quoted-line) -->    CMD_THREAD_CREATE <xml><thread name="MainThread"
pydevd> E
pydevd> E       0.00s - Successfully Loaded helper lib to set tracing to all threads.
pydevd> E       0.07s - Patching args: ['/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/bin/p
pydevd> E       0.00s - sending cmd (quoted-line) -->  CMD_PROCESS_CREATED <process/>
pydevd> E
pydevd> E       0.01s - Patching args: ['/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/bin/p
pydevd> E       0.00s - sending cmd (quoted-line) -->  CMD_PROCESS_CREATED <process/>
pydevd> E
pydevd> E       0.01s - sending cmd (quoted-line) -->    CMD_THREAD_CREATE <xml><thread name="Thread-6%20%
pydevd> E
pydevd> E       0.00s - sending cmd (quoted-line) -->    CMD_THREAD_CREATE <xml><thread name="Thread-7%20%
pydevd> E
pydevd> E       0.00s - sending cmd (quoted-line) -->    CMD_THREAD_CREATE <xml><thread name="Thread-8%20%
pydevd> E
pydevd> E       15.08s - debugger: received >>153       9       <<
pydevd> E
pydevd> E       0.00s - Received command: CMD_THREAD_DUMP_TO_STDERR 153 9
pydevd>
pydevd> tests_python/debugger_unittest.py:651: AssertionError
pydevd> ----------------------------- Captured stdout call -----------------------------
pydevd> start_socket
pydevd> Waiting in socket.accept()
pydevd> executing: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/bin/python3.10 -u /private/
pydevd> Logging to: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbld1/pytest-0/test_
pydevd> Both processes started
pydevd> Test Writer Thread Socket: <socket.socket fd=22, family=AddressFamily.AF_INET, type=SocketKind.SOC
pydevd> Test Writer Thread Written CMD_VERSION: 501     1       1.0     UNIX    ID
pydevd> Test Reader Thread Received 501 1       %40%40BUILD_NUMBER%40%40
pydevd>
pydevd> Test Reader Thread Received 501 1       %40%40BUILD_NUMBER%40%40
pydevd> Test Writer Thread Written CMD_SET_BREAK: 111   3       1       python-line     /private/tmp/nix-b
pydevd> Test Writer Thread Written CMD_SET_BREAK: 111   5       2       python-line     /private/tmp/nix-b
pydevd> Test Writer Thread Written CMD_RUN: 101 7
pydevd> Message returned in get_next_message(): 501     1       @@BUILD_NUMBER@@ --  ctx: wait_for_message
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger.
pydevd>
pydevd> Test Reader Thread Received 103 4       <xml><thread name="MainThread" id="pid_6801_id_4438251344"
pydevd>
pydevd> Test Reader Thread Received 103 4       <xml><thread name="MainThread" id="pid_6801_id_4438251344"
pydevd> Message returned in get_next_message(): 103     4       <xml><thread name="MainThread" id="pid_680
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger.
pydevd>
pydevd> Test Reader Thread Received 149 6       <process/>
pydevd>
pydevd> Test Reader Thread Received 149 6       <process/>
pydevd> Message returned in get_next_message(): 149     6       <process/> --  ctx: wait_for_message, aske
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger.
pydevd>
pydevd> Test Reader Thread Received 149 8       <process/>
pydevd>
pydevd> Test Reader Thread Received 149 8       <process/>
pydevd> Message returned in get_next_message(): 149     8       <process/> --  ctx: wait_for_message, aske
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger.
pydevd>
pydevd> Test Reader Thread Received 103 10      <xml><thread name="Thread-6%2520%2528_handle_workers%2529"
pydevd>
pydevd> Test Reader Thread Received 103 10      <xml><thread name="Thread-6%2520%2528_handle_workers%2529"
pydevd> Message returned in get_next_message(): 103     10      <xml><thread name="Thread-6 (_handle_worke
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger.
pydevd>
pydevd> Test Reader Thread Received 103 12      <xml><thread name="Thread-7%2520%2528_handle_tasks%2529" i
pydevd>
pydevd> Test Reader Thread Received 103 12      <xml><thread name="Thread-7%2520%2528_handle_tasks%2529" i
pydevd> Message returned in get_next_message(): 103     12      <xml><thread name="Thread-7 (_handle_tasks
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger.
pydevd>
pydevd> Test Reader Thread Received 103 14      <xml><thread name="Thread-8%2520%2528_handle_results%2529"
pydevd>
pydevd> Test Reader Thread Received 103 14      <xml><thread name="Thread-8%2520%2528_handle_results%2529"
pydevd> Message returned in get_next_message(): 103     14      <xml><thread name="Thread-8 (_handle_resul
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger.
pydevd>
pydevd> Test Writer Thread Written CMD_VERSION: 501     1       1.0     UNIX    ID
pydevd> Test Writer Thread Written CMD_SET_BREAK: 111   3       1       python-line     /private/tmp/nix-b
pydevd> Test Writer Thread Written CMD_SET_BREAK: 111   5       2       python-line     /private/tmp/nix-b
pydevd> Test Writer Thread Written CMD_RUN: 101 7
pydevd>   *** Multiprocess Reader Thread Received 501   1       %40%40BUILD_NUMBER%40%40
pydevd>
pydevd> Test Reader Thread Received 501 1       %40%40BUILD_NUMBER%40%40
pydevd> Message returned in get_next_message(): 501     1       @@BUILD_NUMBER@@ --  ctx: wait_for_message
pydevd>
pydevd>   *** Multiprocess Reader Thread Received 103   4       <xml><thread name="MainThread" id="pid_680
pydevd>
pydevd> Test Reader Thread Received 103 4       <xml><thread name="MainThread" id="pid_6802_id_4440904736"
pydevd> Message returned in get_next_message(): 103     4       <xml><thread name="MainThread" id="pid_680
pydevd>
pydevd> Test Writer Thread Written CMD_THREAD_DUMP_TO_STDERR: 153       9
pydevd> ----------------------------- Captured stderr call -----------------------------
pydevd> Ignored message: '501\t1\t@@BUILD_NUMBER@@'
pydevd> Ignored message: '103\t4\t<xml><thread name="MainThread" id="pid_6801_id_4438251344" /></xml>'
pydevd> Ignored message: '149\t6\t<process/>'
pydevd> Ignored message: '149\t8\t<process/>'
pydevd> Ignored message: '103\t10\t<xml><thread name="Thread-6 (_handle_workers)" id="pid_6801_id_44587306
pydevd> Ignored message: '103\t12\t<xml><thread name="Thread-7 (_handle_tasks)" id="pid_6801_id_4458734656
pydevd> Ignored message: '103\t14\t<xml><thread name="Thread-8 (_handle_results)" id="pid_6801_id_44587342
pydevd> Ignored message: '501\t1\t@@BUILD_NUMBER@@'
pydevd> Ignored message: '103\t4\t<xml><thread name="MainThread" id="pid_6802_id_4440904736" /></xml>'
pydevd> ***********
pydevd> ***********
pydevd> ***********
pydevd> Traceback (most recent call last):
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unittest
pydevd>     msg = self._queue.get(block=True, timeout=timeout)
pydevd>   File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/queue.py", line
pydevd>     raise Empty
pydevd> _queue.Empty
pydevd>
pydevd> During handling of the above exception, another exception occurred:
pydevd>
pydevd> Traceback (most recent call last):
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unittest
pydevd>     yield dct_with_stdout_stder
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unittest
pydevd>     yield writer
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_fixtures
pydevd>     yield writer
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger.py"
pydevd>     hit2 = writer.wait_for_breakpoint_hit()
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unittest
pydevd>     msg = self.wait_for_message(accept_message, timeout=timeout)
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unittest
pydevd>     last = self.get_next_message('wait_for_message', timeout=timeout)
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unittest
pydevd>     return self.reader_thread.get_next_message(context_message, timeout=timeout)
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unittest
pydevd>     raise TimeoutError('No message was written in %s seconds. Error message:\n%s' % (timeout, cont
pydevd> TimeoutError: No message was written in 15 seconds. Error message:
pydevd> wait_for_message
pydevd> ***********
pydevd> ***********
pydevd> ***********
pydevd> stderr: ===============================================================================
pydevd> stderr: Threads running
pydevd> stderr: ================================= Thread Dump =================================
pydevd> stderr:
pydevd> stderr: -------------------------------------------------------------------------------
pydevd> stderr:  Thread Thread-8 (_handle_results)  (daemon: True, pydevd thread: False)
pydevd> stderr:
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydev_bundle/pydev_mon
pydevd> stderr:    ret = self.original_func(*self.args, **self.kwargs)
pydevd> stderr:    self: <multiprocessing.connection.Connection object at 0x109c2ce50>
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self._bootstrap_inner()
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self.run()
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self._target(*self._args, **self._kwargs)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> stderr:    task = get()
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> stderr:    buf = self._recv_bytes()
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> stderr:    buf = self._recv(4)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> stderr:    chunk = read(handle, remaining)
pydevd> stderr:
pydevd> stderr: -------------------------------------------------------------------------------
pydevd> stderr:  Thread Thread-7 (_handle_tasks)  (daemon: True, pydevd thread: False)
pydevd> stderr:
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydev_bundle/pydev_mon
pydevd> stderr:    ret = self.original_func(*self.args, **self.kwargs)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self._bootstrap_inner()
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self.run()
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self._target(*self._args, **self._kwargs)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> stderr:    for taskseq, set_length in iter(taskqueue.get, None):
pydevd> stderr:
pydevd> stderr: -------------------------------------------------------------------------------
pydevd> stderr:  Thread Thread-6 (_handle_workers)  (daemon: True, pydevd thread: False)
pydevd> stderr:
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydev_bundle/pydev_mon
pydevd> stderr:    ret = self.original_func(*self.args, **self.kwargs)
pydevd> stderr:    self: <selectors.PollSelector object at 0x109c2ea40>
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self._bootstrap_inner()
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self.run()
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self._target(*self._args, **self._kwargs)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> stderr:    cls._wait_for_updates(current_sentinels, change_notifier)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> stderr:    wait(sentinels, timeout=timeout)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> stderr:    ready = selector.select(timeout)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/selector
pydevd> stderr:    fd_event_list = self._selector.poll(timeout)
pydevd> stderr:
pydevd> stderr: -------------------------------------------------------------------------------
pydevd> stderr:  Thread pydevd.CheckAliveThread  (daemon: False, pydevd thread: True)
pydevd> stderr:
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydev_bundle/pydev_mon
pydevd> stderr:    ret = self.original_func(*self.args, **self.kwargs)
pydevd> stderr:    self: <Condition(<unlocked _thread.lock object at 0x109b961c0>, 1)>
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self._bootstrap_inner()
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self.run()
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_d
pydevd> stderr:    self._on_run()
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py", line 261, i
pydevd> stderr:    self._wait_event.wait(0.3)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    signaled = self._cond.wait(timeout)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    gotit = waiter.acquire(True, timeout)
pydevd> stderr:
pydevd> stderr: -------------------------------------------------------------------------------
pydevd> stderr:  Thread pydevd.CommandThread  (daemon: True, pydevd thread: True)
pydevd> stderr:
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydev_bundle/pydev_mon
pydevd> stderr:    ret = self.original_func(*self.args, **self.kwargs)
pydevd> stderr:    self: <Condition(<unlocked _thread.lock object at 0x109b7a380>, 1)>
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self._bootstrap_inner()
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self.run()
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_d
pydevd> stderr:    self._on_run()
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py", line 215, i
pydevd> stderr:    self._py_db_command_thread_event.wait(0.3)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    signaled = self._cond.wait(timeout)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    gotit = waiter.acquire(True, timeout)
pydevd> stderr:
pydevd> stderr: -------------------------------------------------------------------------------
pydevd> stderr:  Thread pydevd.Reader  (daemon: True, pydevd thread: True)
pydevd> stderr:
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self._bootstrap_inner()
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self.run()
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_d
pydevd> stderr:    self._on_run()
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_c
pydevd> stderr:    self.process_command(cmd_id, int(args[1]), args[2])
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_c
pydevd> stderr:    self.process_net_command(self.py_db, cmd_id, seq, text)
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_p
pydevd> stderr:    cmd = on_command(py_db, cmd_id, seq, text)
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_p
pydevd> stderr:    pydevd_utils.dump_threads()
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_u
pydevd> stderr:    for i, (filename, lineno, name, line) in enumerate(traceback.extract_stack(frame)):
pydevd> stderr:
pydevd> stderr: -------------------------------------------------------------------------------
pydevd> stderr:  Thread pydevd.Writer  (daemon: True, pydevd thread: True)
pydevd> stderr:
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self._bootstrap_inner()
pydevd> stderr:    self: <Condition(<unlocked _thread.lock object at 0x109b7bfc0>, 1)>
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    self.run()
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_d
pydevd> stderr:    self._on_run()
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_c
pydevd> stderr:    cmd = self._cmd_queue.get(True, 0.1)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/queue.py
pydevd> stderr:    self.not_empty.wait(remaining)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    gotit = waiter.acquire(True, timeout)
pydevd> stderr:
pydevd> stderr: -------------------------------------------------------------------------------
pydevd> stderr:  Thread MainThread  (daemon: False, pydevd thread: False)
pydevd> stderr:
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py", line 3489,
pydevd> stderr:    main()
pydevd> stderr:    self: <Condition(<unlocked _thread.lock object at 0x109c5aec0>, 1)>
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py", line 3482,
pydevd> stderr:    globals = debugger.run(setup['file'], None, None, is_module)
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py", line 2510,
pydevd> stderr:    return self._exec(is_module, entry_point_fn, module_name, file, globals, locals)
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py", line 2517,
pydevd> stderr:    globals = pydevd_runpy.run_path(file, globals, '__main__')
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_r
pydevd> stderr:    return _run_module_code(code, init_globals, run_name,
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_r
pydevd> stderr:    _run_code(code, mod_globals, init_globals,
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundle/pydevd_r
pydevd> stderr:    exec(code, run_globals)
pydevd> stderr:  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/resources/
pydevd> stderr:    pool.map(call, ['1', '2', '3'])
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> stderr:    return self._map_async(func, iterable, mapstar, chunksize).get()
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> stderr:    self.wait(timeout)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/multipro
pydevd> stderr:    self._event.wait(timeout)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    signaled = self._cond.wait(timeout)
pydevd> stderr:  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threadin
pydevd> stderr:    waiter.acquire()
pydevd> stderr:
pydevd> ________________________ test_evaluate_exception_trace _________________________
pydevd>
pydevd> self = <tests_python.debugger_fixtures.DebuggerRunnerSimple object at 0x10d59d2a0>
pydevd> args = ['/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/bin/python3.10', '-u', '/priv
pydevd> writer = <WriterThread(Thread-1122, stopped daemon 123145569652736)>
pydevd>
pydevd>     @contextmanager
pydevd>     def run_process(self, args, writer):
pydevd>         process = self.create_process(args, writer)
pydevd>         writer.process = process
pydevd>         stdout = []
pydevd>         stderr = []
pydevd>         finish = [False]
pydevd>         dct_with_stdout_stder = {}
pydevd>         fail_with_message = False
pydevd>
pydevd>         try:
pydevd>             start_in_daemon_thread(read_process, (process.stdout, stdout, sys.stdout, 'stdout', fi
pydevd>             start_in_daemon_thread(read_process, (process.stderr, stderr, sys.stderr, 'stderr', fi
pydevd>
pydevd>             if SHOW_OTHER_DEBUG_INFO:
pydevd>                 print('Both processes started')
pydevd>
pydevd>             # polls can fail (because the process may finish and the thread still not -- so, we gi
pydevd>             # finish successfully).
pydevd>             initial_time = time.time()
pydevd>             shown_intermediate = False
pydevd>             dumped_threads = False
pydevd>
pydevd>             dct_with_stdout_stder['stdout'] = stdout
pydevd>             dct_with_stdout_stder['stderr'] = stderr
pydevd>             try:
pydevd> >               yield dct_with_stdout_stder
pydevd>
pydevd> tests_python/debugger_unittest.py:521:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> self = <tests_python.debugger_fixtures.DebuggerRunnerSimple object at 0x10d59d2a0>
pydevd> writer_class = <class 'tests_python.debugger_fixtures.case_setup.<locals>.WriterThread'>
pydevd> wait_for_port = True, wait_for_initialization = True, dap = True
pydevd>
pydevd>     @contextmanager
pydevd>     def check_case(self, writer_class, wait_for_port=True, wait_for_initialization=True, dap=False
pydevd>         try:
pydevd>             if callable(writer_class):
pydevd>                 writer = writer_class()
pydevd>             else:
pydevd>                 writer = writer_class
pydevd>             try:
pydevd>                 writer.start()
pydevd>                 if wait_for_port:
pydevd>                     wait_for_condition(lambda: hasattr(writer, 'port'))
pydevd>                 self.writer = writer
pydevd>
pydevd>                 args = self.get_command_line()
pydevd>
pydevd>                 args = self.add_command_line_args(args, dap=dap)
pydevd>
pydevd>                 if SHOW_OTHER_DEBUG_INFO:
pydevd>                     print('executing: %s' % (' '.join(args),))
pydevd>
pydevd>                 with self.run_process(args, writer) as dct_with_stdout_stder:
pydevd>                     try:
pydevd>                         if not wait_for_initialization:
pydevd>                             # The use-case for this is that the debugger can't even start-up in th
pydevd>                             # scenario, as such, sleep a bit so that the output can be collected.
pydevd>                             time.sleep(1)
pydevd>                         elif wait_for_port:
pydevd>                             wait_for_condition(lambda: writer.finished_initialization)
pydevd>                     except TimeoutError:
pydevd>                         sys.stderr.write('Timed out waiting for initialization\n')
pydevd>                         sys.stderr.write('stdout:\n%s\n\nstderr:\n%s\n' % (
pydevd>                             ''.join(dct_with_stdout_stder['stdout']),
pydevd>                             ''.join(dct_with_stdout_stder['stderr']),
pydevd>                         ))
pydevd>                         raise
pydevd>                     finally:
pydevd>                         writer.get_stdout = lambda: ''.join(dct_with_stdout_stder['stdout'])
pydevd>                         writer.get_stderr = lambda: ''.join(dct_with_stdout_stder['stderr'])
pydevd>
pydevd> >                   yield writer
pydevd>
pydevd> tests_python/debugger_unittest.py:464:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> self = <tests_python.debugger_fixtures.case_setup.<locals>.CaseSetup object at 0x10ea0bf10>
pydevd> filename = '/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbld1/pytest-0/test_
pydevd> wait_for_port = True, wait_for_initialization = True, kwargs = {}
pydevd> shutil = <module 'shutil' from '/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/py
pydevd> writer = <WriterThread(Thread-1122, stopped daemon 123145569652736)>
pydevd>
pydevd>     @contextmanager
pydevd>     def test_file(
pydevd>             self,
pydevd>             filename,
pydevd>             wait_for_port=True,
pydevd>             wait_for_initialization=True,
pydevd>             **kwargs
pydevd>         ):
pydevd>         import shutil
pydevd>         filename = debugger_unittest._get_debugger_test_file(filename)
pydevd>         if self.check_non_ascii:
pydevd>             basedir = str(tmpdir)
pydevd>             if isinstance(basedir, bytes):
pydevd>                 basedir = basedir.decode('utf-8')
pydevd>             if isinstance(filename, bytes):
pydevd>                 filename = filename.decode('utf-8')
pydevd>
pydevd>             new_dir = os.path.join(basedir, self.NON_ASCII_CHARS)
pydevd>             os.makedirs(new_dir)
pydevd>
pydevd>             new_filename = os.path.join(new_dir, self.NON_ASCII_CHARS + os.path.basename(filename)
pydevd>             shutil.copyfile(filename, new_filename)
pydevd>             filename = new_filename
pydevd>
pydevd>         WriterThread.TEST_FILE = filename
pydevd>         for key, value in kwargs.items():
pydevd>             assert hasattr(WriterThread, key)
pydevd>             setattr(WriterThread, key, value)
pydevd>
pydevd>         with runner.check_case(
pydevd>                 WriterThread,
pydevd>                 wait_for_port=wait_for_port,
pydevd>                 wait_for_initialization=wait_for_initialization,
pydevd>                 dap=self.dap
pydevd>             ) as writer:
pydevd> >           yield writer
pydevd>
pydevd> tests_python/debugger_fixtures.py:286:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> case_setup_dap = <tests_python.debugger_fixtures.case_setup.<locals>.CaseSetup object at 0x10ea0bf
pydevd> pyfile = <function pyfile.<locals>.factory at 0x10ea75a20>
pydevd>
pydevd>     def test_evaluate_exception_trace(case_setup_dap, pyfile):
pydevd>
pydevd>         @pyfile
pydevd>         def exception_trace_file():
pydevd>
pydevd>             class A(object):
pydevd>
pydevd>                 def __init__(self, a):
pydevd>                     pass
pydevd>
pydevd>             def method():
pydevd>                 A()
pydevd>
pydevd>             def method2():
pydevd>                 method()
pydevd>
pydevd>             def method3():
pydevd>                 method2()
pydevd>
pydevd>             print('TEST SUCEEDED')  # Break here
pydevd>
pydevd>         with case_setup_dap.test_file(exception_trace_file) as writer:
pydevd>             json_facade = JsonFacade(writer)
pydevd>             json_facade.write_launch(justMyCode=False)
pydevd>
pydevd>             json_facade.write_set_breakpoints(writer.get_line_index_with_content('Break here'))
pydevd>             json_facade.write_make_initial_run()
pydevd>
pydevd>             json_hit = json_facade.wait_for_thread_stopped()
pydevd>
pydevd>             exec_response = json_facade.evaluate('method3()', json_hit.frame_id, 'repl', success=F
pydevd> >           assert 'pydevd' not in exec_response.message  # i.e.: don't show pydevd in the trace
pydevd> E           assert 'pydevd' not in 'Traceback (most recent call last):\n  File "<string>", line 1,
pydevd> E             'pydevd' is contained here:
pydevd> E               Traceback (most recent call last):
pydevd> E                 File "<string>", line 1, in <module>
pydevd> E                 File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbld1/py
pydevd> E             ?                                           ++++++
pydevd> E                   method2()
pydevd> E                 File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbld1/py
pydevd> E                   method()
pydevd> E                 File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbld1/py
pydevd> E                   A()
pydevd> E               TypeError: A.__init__() missing 1 required positional argument: 'a'
pydevd>
pydevd> tests_python/test_debugger_json.py:3367: AssertionError
pydevd>
pydevd> During handling of the above exception, another exception occurred:
pydevd>
pydevd> case_setup_dap = <tests_python.debugger_fixtures.case_setup.<locals>.CaseSetup object at 0x10ea0bf
pydevd> pyfile = <function pyfile.<locals>.factory at 0x10ea75a20>
pydevd>
pydevd>     def test_evaluate_exception_trace(case_setup_dap, pyfile):
pydevd>
pydevd>         @pyfile
pydevd>         def exception_trace_file():
pydevd>
pydevd>             class A(object):
pydevd>
pydevd>                 def __init__(self, a):
pydevd>                     pass
pydevd>
pydevd>             def method():
pydevd>                 A()
pydevd>
pydevd>             def method2():
pydevd>                 method()
pydevd>
pydevd>             def method3():
pydevd>                 method2()
pydevd>
pydevd>             print('TEST SUCEEDED')  # Break here
pydevd>
pydevd> >       with case_setup_dap.test_file(exception_trace_file) as writer:
pydevd>
pydevd> tests_python/test_debugger_json.py:3357:
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd> /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/contextlib.py:153: in _
pydevd>     self.gen.throw(typ, value, traceback)
pydevd> tests_python/debugger_fixtures.py:280: in test_file
pydevd>     with runner.check_case(
pydevd> /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/contextlib.py:153: in _
pydevd>     self.gen.throw(typ, value, traceback)
pydevd> tests_python/debugger_unittest.py:445: in check_case
pydevd>     with self.run_process(args, writer) as dct_with_stdout_stder:
pydevd> /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/contextlib.py:153: in _
pydevd>     self.gen.throw(typ, value, traceback)
pydevd> tests_python/debugger_unittest.py:606: in run_process
pydevd>     self.fail_with_message(str(e), stdout, stderr, writer)
pydevd> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
pydevd>
pydevd> self = <tests_python.debugger_fixtures.DebuggerRunnerSimple object at 0x10d59d2a0>
pydevd> msg = 'assert \'pydevd\' not in \'Traceback (most recent call last):\\n  File "<string>", line 1,
pydevd> stdout = [], stderr = []
pydevd> writerThread = <WriterThread(Thread-1122, stopped daemon 123145569652736)>
pydevd>
pydevd>     def fail_with_message(self, msg, stdout, stderr, writerThread):
pydevd>         log_contents = ''
pydevd>         for f in pydev_log.list_log_files(self.pydevd_debug_file):
pydevd>             if os.path.exists(f):
pydevd>                 with open(f, 'r') as stream:
pydevd>                     log_contents += '\n-------------------- %s ------------------\n\n' % (f,)
pydevd>                     log_contents += stream.read()
pydevd>         msg += ("\n\n===========================\nStdout: \n" + ''.join(stdout) +
pydevd>             "\n\n===========================\nStderr:" + ''.join(stderr) +
pydevd>             "\n\n===========================\nWriter Log:\n" + '\n'.join(getattr(writerThread, 'lo
pydevd>             "\n\n===========================\nLog:" + log_contents)
pydevd>
pydevd>         if IS_JYTHON:
pydevd>             # It seems we have some spurious errors which make Jython tests flaky (on a test run i
pydevd>             # not unusual for one test among all the tests to fail with this error on Jython).
pydevd>             # The usual traceback in this case is:
pydevd>             #
pydevd>             # Traceback (most recent call last):
pydevd>             #   File "/home/travis/build/fabioz/PyDev.Debugger/_pydevd_bundle/pydevd_comm.py", lin
pydevd>             #     line = self._read_line()
pydevd>             #   File "/home/travis/build/fabioz/PyDev.Debugger/_pydevd_bundle/pydevd_comm.py", lin
pydevd>             #     r = self.sock.recv(1024)
pydevd>             #   File "/home/travis/build/fabioz/PyDev.Debugger/_pydevd_bundle/pydevd_comm.py", lin
pydevd>             #     r = self.sock.recv(1024)
pydevd>             #   File "/home/travis/jython/Lib/_socket.py", line 1270, in recv
pydevd>             #     data, _ = self._get_message(bufsize, "recv")
pydevd>             #   File "/home/travis/jython/Lib/_socket.py", line 384, in handle_exception
pydevd>             #     raise _map_exception(jlx)
pydevd>             # error: [Errno -1] Unmapped exception: java.lang.NullPointerException
pydevd>             #
pydevd>             # So, ignore errors in this situation.
pydevd>
pydevd>             if 'error: [Errno -1] Unmapped exception: java.lang.NullPointerException' in msg:
pydevd>                 raise IgnoreFailureError()
pydevd> >       raise AssertionError(msg)
pydevd> E       assert 'pydevd' not in 'Traceback (most recent call last):\n  File "<string>", line 1, in
pydevd> E         'pydevd' is contained here:
pydevd> E           Traceback (most recent call last):
pydevd> E             File "<string>", line 1, in <module>
pydevd> E             File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbld1/pytest
pydevd> E         ?                                           ++++++
pydevd> E               method2()
pydevd> E             File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbld1/pytest
pydevd> E               method()
pydevd> E             File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbld1/pytest
pydevd> E               A()
pydevd> E           TypeError: A.__init__() missing 1 required positional argument: 'a'
pydevd> E
pydevd> E       ===========================
pydevd> E       Stdout:
pydevd> E
pydevd> E
pydevd> E       ===========================
pydevd> E       Stderr:
pydevd> E
pydevd> E       ===========================
pydevd> E       Writer Log:
pydevd> E       write: CMD_VERSION: 501 1       1.0     UNIX    ID
pydevd> E       start_socket
pydevd> E       write: {"type": "request", "command": "launch", "arguments": {"justMyCode": false, "noDebu
pydevd> E       write: {"type": "request", "command": "setBreakpoints", "arguments": {"source": {"path": "
pydevd> E       write: {"type": "request", "command": "configurationDone", "seq": 7, "arguments": {}}
pydevd> E       write: {"type": "request", "command": "stackTrace", "arguments": {"threadId": 1, "format":
pydevd> E       write: {"type": "request", "command": "evaluate", "arguments": {"expression": "method3()",
pydevd> E
pydevd> E       ===========================
pydevd> E       Log:
pydevd> E       -------------------- /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbl
pydevd> E
pydevd> E       0.14s - Using GEVENT_SUPPORT: False
pydevd> E       0.00s - Using GEVENT_SHOW_PAUSED_GREENLETS: False
pydevd> E       0.00s - pydevd __file__: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydev
pydevd> E       0.00s - Using PYDEVD_IPYTHON_COMPATIBLE_DEBUGGING: False
pydevd> E       0.00s - Initial arguments: (['/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/
pydevd> E       0.00s - Current pid: 8370
pydevd> E       0.00s - Using cython: False
pydevd> E       0.00s - Using frame eval: False
pydevd> E       0.00s - Using gevent mode: False / imported gevent module support: False
pydevd> E       0.00s - Original sys.argv: ['/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/p
pydevd> E       0.00s - Executing file /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nix
pydevd> E       0.00s - arguments: (['/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixb
pydevd> E       0.00s - pydevd: Use libraries filter: False
pydevd> E
pydevd> E       0.00s - IDE_PROJECT_ROOTS []
pydevd> E
pydevd> E       0.00s - Collecting default library roots.
pydevd> E       0.00s - LIBRARY_ROOTS ['/homeless-shelter/.local/lib/python3.10/site-packages', '/nix/stor
pydevd> E
pydevd> E       0.00s - sending cmd (quoted-line) -->     CMD_SET_PROTOCOL
pydevd> E
pydevd> E       0.00s - Apply debug mode: debugpy-dap
pydevd> E       0.00s - Qt support mode: auto
pydevd> E       0.00s - Connecting to 127.0.0.1:50657
pydevd> E       0.00s - Connected.
pydevd> E       0.00s - Applying patching to hide pydevd threads (Py3 version).
pydevd> E       0.00s - debugger: received >>501        1       1.0     UNIX    ID<<
pydevd> E
pydevd> E       0.00s - Received command: CMD_VERSION 501       1       1.0     UNIX    ID
pydevd> E
pydevd> E       0.01s - Process LaunchRequest: {
pydevd> E           "arguments": {
pydevd> E               "justMyCode": false,
pydevd> E               "noDebug": false
pydevd> E           },
pydevd> E           "command": "launch",
pydevd> E           "seq": 3,
pydevd> E           "type": "request"
pydevd> E       }
pydevd> E
pydevd> E       0.00s - sending cmd (http_json) -->    CMD_PROCESS_EVENT {"type": "event", "event": "proce
pydevd> E
pydevd> E       0.00s - pydevd: Use libraries filter: False
pydevd> E
pydevd> E       0.00s - Show return values: False
pydevd> E       0.00s - sending cmd (http_json) -->           CMD_RETURN {"type": "event", "event": "initi
pydevd> E
pydevd> E       0.00s - sending cmd (http_json) -->           CMD_RETURN {"type": "response", "request_seq
pydevd> E
pydevd> E       0.00s - Process SetBreakpointsRequest: {
pydevd> E           "arguments": {
pydevd> E               "breakpoints": [
pydevd> E                   {
pydevd> E                       "line": 16
pydevd> E                   }
pydevd> E               ],
pydevd> E               "source": {
pydevd> E                   "path": "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbl
pydevd> E               }
pydevd> E           },
pydevd> E           "command": "setBreakpoints",
pydevd> E           "seq": 5,
pydevd> E           "type": "request"
pydevd> E       }
pydevd> E
pydevd> E       0.00s - Request for breakpoint in: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/py
pydevd> E       0.00s - Breakpoint (after path translation) in: /private/tmp/nix-build-python3.10-pydevd-2
pydevd> E       0.00s - Added breakpoint:/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_n
pydevd> E
pydevd> E       0.00s - sending cmd (http_json) -->           CMD_RETURN {"type": "response", "request_seq
pydevd> E
pydevd> E       0.00s - Process ConfigurationDoneRequest: {
pydevd> E           "arguments": {},
pydevd> E           "command": "configurationDone",
pydevd> E           "seq": 7,
pydevd> E           "type": "request"
pydevd> E       }
pydevd> E
pydevd> E       0.00s - sending cmd (http_json) -->           CMD_RETURN {"type": "response", "request_seq
pydevd> E
pydevd> E       0.16s - sending cmd (http_json) -->    CMD_THREAD_CREATE {"type": "event", "event": "threa
pydevd> E
pydevd> E       0.00s - Successfully Loaded helper lib to set tracing to all threads.
pydevd> E       0.00s - Suspending all threads except: <_MainThread(MainThread, started 4419724800)>
pydevd> E       0.00s - PyDB.do_wait_suspend
pydevd> E       name: <module> (line: 16)
pydevd> E        file: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbld1/pytest-0/te
pydevd> E        event: line
pydevd> E        arg: None
pydevd> E        step: CMD_STEP_INTO (original step: <Unknown: -1>)
pydevd> E        thread: <_MainThread(MainThread, started 4419724800)>, thread id: pid_8370_id_4326823760,
pydevd> E       0.00s -   Stack: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbld1/p
pydevd> E       0.00s -   Stack: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundl
pydevd> E       0.00s -   Stack: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundl
pydevd> E       0.00s -   Stack: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/_pydevd_bundl
pydevd> E       0.00s -   Stack: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py, _e
pydevd> E       0.00s -   Stack: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py, ru
pydevd> E       0.00s -   Stack: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py, ma
pydevd> E       0.00s -   Stack: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd.py, <m
pydevd> E       0.00s - Sending suspend notification.
pydevd> E       0.00s - sending cmd (http_json) --> CMD_THREAD_SUSPEND_SINGLE_NOTIFICATION {"type": "event
pydevd> E
pydevd> E       0.00s - Process StackTraceRequest: {
pydevd> E           "arguments": {
pydevd> E               "format": {},
pydevd> E               "threadId": 1
pydevd> E           },
pydevd> E           "command": "stackTrace",
pydevd> E           "seq": 9,
pydevd> E           "type": "request"
pydevd> E       }
pydevd> E
pydevd> E       0.00s - sending cmd (http_json) -->     CMD_MODULE_EVENT {"type": "event", "event": "modul
pydevd> E
pydevd> E       0.00s - sending cmd (http_json) -->           CMD_RETURN {"type": "response", "request_seq
pydevd> E
pydevd> E       0.00s - Process EvaluateRequest: {
pydevd> E           "arguments": {
pydevd> E               "context": "repl",
pydevd> E               "expression": "method3()",
pydevd> E               "format": {},
pydevd> E               "frameId": 2
pydevd> E           },
pydevd> E           "command": "evaluate",
pydevd> E           "seq": 11,
pydevd> E           "type": "request"
pydevd> E       }
pydevd> E
pydevd> E       0.05s - processing internal command: InternalThreadCommands(<function internal_evaluate_ex
pydevd> E       0.00s - sending cmd (http_json) -->           CMD_RETURN {"type": "response", "request_seq
pydevd>
pydevd> tests_python/debugger_unittest.py:651: AssertionError
pydevd> ----------------------------- Captured stdout call -----------------------------
pydevd> start_socket
pydevd> Waiting in socket.accept()
pydevd> executing: /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/bin/python3.10 -u /private/
pydevd> Logging to: /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbld1/pytest-0/test_
pydevd> Both processes started
pydevd> Test Writer Thread Socket: <socket.socket fd=22, family=AddressFamily.AF_INET, type=SocketKind.SOC
pydevd> Test Writer Thread Written CMD_VERSION: 501     1       1.0     UNIX    ID
pydevd> Test Writer Thread Written {"type": "request", "command": "launch", "arguments": {"justMyCode": fa
pydevd> Test Reader Thread Received Content-Length: 300
pydevd>
pydevd> Test Reader Thread Received
pydevd>
pydevd> Test Reader Thread Received {"type": "event", "event": "process", "body": {"name": "/private/tmp/n
pydevd> Message returned in get_next_message(): {"type": "event", "event": "process", "body": {"name": "/p
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger_
pydevd>
pydevd> Test Reader Thread Received Content-Length: 73
pydevd>
pydevd> Test Reader Thread Received
pydevd>
pydevd> Test Reader Thread Received {"type": "event", "event": "initialized", "seq": 6, "pydevd_cmd_id": 5
pydevd> Test Reader Thread Received Content-Length: 108
pydevd> Message returned in get_next_message(): {"type": "event", "event": "initialized", "seq": 6, "pydev
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger_
pydevd>
pydevd>
pydevd> Test Reader Thread Received
pydevd>
pydevd> Test Reader Thread Received {"type": "response", "request_seq": 3, "success": true, "command": "la
pydevd> Message returned in get_next_message(): {"type": "response", "request_seq": 3, "success": true, "c
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger_
pydevd>
pydevd> Test Writer Thread Written {"type": "request", "command": "setBreakpoints", "arguments": {"source"
pydevd> Test Reader Thread Received Content-Length: 344
pydevd>
pydevd> Test Reader Thread Received
pydevd>
pydevd> Test Reader Thread Received {"type": "response", "request_seq": 5, "success": true, "command": "se
pydevd> Message returned in get_next_message(): {"type": "response", "request_seq": 5, "success": true, "c
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger_
pydevd>
pydevd> Test Writer Thread Written {"type": "request", "command": "configurationDone", "seq": 7, "argument
pydevd> Test Reader Thread Received Content-Length: 120
pydevd>
pydevd> Test Reader Thread Received
pydevd>
pydevd> Test Reader Thread Received {"type": "response", "request_seq": 7, "success": true, "command": "co
pydevd> Message returned in get_next_message(): {"type": "response", "request_seq": 7, "success": true, "c
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger_
pydevd>
pydevd> Test Reader Thread Received Content-Length: 115
pydevd>
pydevd> Test Reader Thread Received
pydevd>
pydevd> Test Reader Thread Received {"type": "event", "event": "thread", "body": {"reason": "started", "th
pydevd> Message returned in get_next_message(): {"type": "event", "event": "thread", "body": {"reason": "s
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger_
pydevd>
pydevd> Test Reader Thread Received Content-Length: 174
pydevd>
pydevd> Test Reader Thread Received
pydevd>
pydevd> Test Reader Thread Received {"type": "event", "event": "stopped", "body": {"reason": "breakpoint",
pydevd> Message returned in get_next_message(): {"type": "event", "event": "stopped", "body": {"reason": "
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger_
pydevd>
pydevd> Test Writer Thread Written {"type": "request", "command": "stackTrace", "arguments": {"threadId":
pydevd> Test Reader Thread Received Content-Length: 284
pydevd>
pydevd> Test Reader Thread Received
pydevd>
pydevd> Test Reader Thread Received {"type": "event", "event": "module", "body": {"reason": "new", "module
pydevd> Test Reader Thread Received Content-Length: 395
pydevd> Message returned in get_next_message(): {"type": "event", "event": "module", "body": {"reason": "n
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger_
pydevd>
pydevd>
pydevd> Test Reader Thread Received
pydevd>
pydevd> Test Reader Thread Received {"type": "response", "request_seq": 9, "success": true, "command": "st
pydevd> Message returned in get_next_message(): {"type": "response", "request_seq": 9, "success": true, "c
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger_
pydevd>
pydevd> Test Writer Thread Written {"type": "request", "command": "evaluate", "arguments": {"expression":
pydevd> Test Reader Thread Received Content-Length: 1581
pydevd>
pydevd> Test Reader Thread Received
pydevd>
pydevd> Test Reader Thread Received {"type": "response", "request_seq": 11, "success": false, "command": "
pydevd> Message returned in get_next_message(): {"type": "response", "request_seq": 11, "success": false,
pydevd>  --  File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger_
pydevd>
pydevd> ----------------------------- Captured stderr call -----------------------------
pydevd> Ignored message: '{"type": "event", "event": "process", "body": {"name": "/private/tmp/nix-build-p
pydevd> Ignored message: '{"type": "event", "event": "initialized", "seq": 6, "pydevd_cmd_id": 502}'
pydevd> Ignored message: '{"type": "event", "event": "thread", "body": {"reason": "started", "threadId": 1
pydevd> Ignored message: '{"type": "event", "event": "module", "body": {"reason": "new", "module": {"id":
pydevd> ***********
pydevd> ***********
pydevd> ***********
pydevd> Traceback (most recent call last):
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unittest
pydevd>     yield dct_with_stdout_stder
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unittest
pydevd>     yield writer
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_fixtures
pydevd>     yield writer
pydevd>   File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger_jso
pydevd>     assert 'pydevd' not in exec_response.message  # i.e.: don't show pydevd in the trace
pydevd> AssertionError: assert 'pydevd' not in 'Traceback (most recent call last):\n  File "<string>", lin
pydevd>   'pydevd' is contained here:
pydevd>     Traceback (most recent call last):
pydevd>       File "<string>", line 1, in <module>
pydevd>       File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbld1/pytest-0/test_
pydevd>   ?                                           ++++++
pydevd>         method2()
pydevd>       File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbld1/pytest-0/test_
pydevd>         method()
pydevd>       File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/pytest-of-_nixbld1/pytest-0/test_
pydevd>         A()
pydevd>     TypeError: A.__init__() missing 1 required positional argument: 'a'
pydevd> ***********
pydevd> ***********
pydevd> ***********
pydevd> =============================== warnings summary ===============================
pydevd> ../../../../nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site
pydevd>   /nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages
pydevd>     self.import_plugin(import_spec)
pydevd>
pydevd> pydevd_plugins/extensions/__init__.py:4
pydevd>   /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd_plugins/extensions/__init__.p
pydevd>   Implementing implicit namespace packages (as specified in PEP 420) is preferred to `pkg_resource
pydevd>     __import__('pkg_resources').declare_namespace(__name__)
pydevd>
pydevd> ../../../../nix/store/90vgvw70vlqj933grw0qvpad2ac9rhq7-python3.10-setuptools-67.4.0/lib/python3.10
pydevd>   /nix/store/90vgvw70vlqj933grw0qvpad2ac9rhq7-python3.10-setuptools-67.4.0/lib/python3.10/site-pac
pydevd>   Implementing implicit namespace packages (as specified in PEP 420) is preferred to `pkg_resource
pydevd>     declare_namespace(parent)
pydevd>
pydevd> tests_python/test_fixtures.py:50
pydevd>   /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_fixtures.py:50: Py
pydevd>   Use @pytest.fixture instead; they are the same.
pydevd>     def _dummy_socket():
pydevd>
pydevd> pydevd_plugins/extensions/types/__init__.py:4
pydevd>   /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/pydevd_plugins/extensions/types/__in
pydevd>   Implementing implicit namespace packages (as specified in PEP 420) is preferred to `pkg_resource
pydevd>     __import__('pkg_resources').declare_namespace(__name__)
pydevd>
pydevd> ../../../../nix/store/90vgvw70vlqj933grw0qvpad2ac9rhq7-python3.10-setuptools-67.4.0/lib/python3.10
pydevd>   /nix/store/90vgvw70vlqj933grw0qvpad2ac9rhq7-python3.10-setuptools-67.4.0/lib/python3.10/site-pac
pydevd>   Implementing implicit namespace packages (as specified in PEP 420) is preferred to `pkg_resource
pydevd>     declare_namespace(parent)
pydevd>
pydevd> tests_python/test_pydevd_io.py:124
pydevd>   /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_pydevd_io.py:124:
pydevd>   Use @pytest.fixture instead; they are the same.
pydevd>     def _redirect_context():
pydevd>
pydevd> tests_python/test_timeout_tracker.py:10
pydevd>   /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_timeout_tracker.py
pydevd>   Use @pytest.fixture instead; they are the same.
pydevd>     @pytest.yield_fixture(autouse=True)
pydevd>
pydevd> tests_python/test_tracing_on_top_level.py:122
pydevd>   /private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_tracing_on_top_lev
pydevd>   Use @pytest.fixture instead; they are the same.
pydevd>     def trace_top_level():
pydevd>
pydevd> tests_python/test_debugger.py::test_multiprocessing_simple[_debugger_case_multiprocessing_pool.py]
pydevd>   /nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages
pydevd>
pydevd>   Traceback (most recent call last):
pydevd>     File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unitte
pydevd>       msg = self._queue.get(block=True, timeout=timeout)
pydevd>     File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/queue.py", li
pydevd>       raise Empty
pydevd>   _queue.Empty
pydevd>
pydevd>   During handling of the above exception, another exception occurred:
pydevd>
pydevd>   Traceback (most recent call last):
pydevd>     File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threading.py"
pydevd>       self.run()
pydevd>     File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger.p
pydevd>       hit = writer2.wait_for_breakpoint_hit()
pydevd>     File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unitte
pydevd>       msg = self.wait_for_message(accept_message, timeout=timeout)
pydevd>     File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unitte
pydevd>       last = self.get_next_message('wait_for_message', timeout=timeout)
pydevd>     File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unitte
pydevd>       return self.reader_thread.get_next_message(context_message, timeout=timeout)
pydevd>     File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unitte
pydevd>       raise TimeoutError('No message was written in %s seconds. Error message:\n%s' % (timeout, co
pydevd>   TimeoutError: No message was written in 15 seconds. Error message:
pydevd>   wait_for_message
pydevd>
pydevd>     warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))
pydevd>
pydevd> tests_python/test_debugger.py::test_multiprocessing_with_stopped_breakpoints[0]
pydevd>   /nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages
pydevd>
pydevd>   Traceback (most recent call last):
pydevd>     File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unitte
pydevd>       msg = self._queue.get(block=True, timeout=timeout)
pydevd>     File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/queue.py", li
pydevd>       raise Empty
pydevd>   _queue.Empty
pydevd>
pydevd>   During handling of the above exception, another exception occurred:
pydevd>
pydevd>   Traceback (most recent call last):
pydevd>     File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threading.py"
pydevd>       self.run()
pydevd>     File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/test_debugger.p
pydevd>       hit = writer2.wait_for_breakpoint_hit()
pydevd>     File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unitte
pydevd>       msg = self.wait_for_message(accept_message, timeout=timeout)
pydevd>     File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unitte
pydevd>       last = self.get_next_message('wait_for_message', timeout=timeout)
pydevd>     File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unitte
pydevd>       return self.reader_thread.get_next_message(context_message, timeout=timeout)
pydevd>     File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unitte
pydevd>       raise TimeoutError('No message was written in %s seconds. Error message:\n%s' % (timeout, co
pydevd>   TimeoutError: No message was written in 15 seconds. Error message:
pydevd>   wait_for_message
pydevd>
pydevd>     warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))
pydevd>
pydevd> tests_python/test_debugger.py::test_debugger_shadowed_imports[module_name_and_content0]
pydevd>   /nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages
pydevd>
pydevd>   Traceback (most recent call last):
pydevd>     File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threading.py"
pydevd>       self.run()
pydevd>     File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unitte
pydevd>       self.start_socket()
pydevd>     File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unitte
pydevd>       new_socket, addr = server_socket.accept()
pydevd>     File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/socket.py", l
pydevd>       fd, addr = self._accept()
pydevd>   ConnectionAbortedError: [Errno 53] Software caused connection abort
pydevd>
pydevd>     warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))
pydevd>
pydevd> tests_python/test_debugger.py::test_debugger_shadowed_imports[module_name_and_content1]
pydevd>   /nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages
pydevd>
pydevd>   Traceback (most recent call last):
pydevd>     File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/threading.py"
pydevd>       self.run()
pydevd>     File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unitte
pydevd>       self.start_socket()
pydevd>     File "/private/tmp/nix-build-python3.10-pydevd-2.9.6.drv-0/source/tests_python/debugger_unitte
pydevd>       new_socket, addr = server_socket.accept()
pydevd>     File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/socket.py", l
pydevd>       fd, addr = self._accept()
pydevd>   ConnectionAbortedError: [Errno 53] Software caused connection abort
pydevd>
pydevd>     warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))
pydevd>
pydevd> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
pydevd> =========================== short test summary info ============================
pydevd> FAILED tests_python/test_debugger.py::test_multiprocessing_simple[_debugger_case_multiprocessing_2
pydevd> FAILED tests_python/test_debugger.py::test_multiprocessing_simple[_debugger_case_multiprocessing_p
pydevd> FAILED tests_python/test_debugger_json.py::test_evaluate_exception_trace - assert 'pydevd' not in
pydevd> = 3 failed, 693 passed, 120 skipped, 22 deselected, 13 warnings in 721.86s (0:12:01) =
pydevd> /nix/store/rbws9384qkpv27v3m2k8lg42fz9ql1s1-stdenv-darwin/setup: line 1606: pop_var_context: head
of shell_variables not a function context
error: builder for '/nix/store/kpnbiq160sq2w11sll5rr72bl71d362s-python3.10-pydevd-2.9.6.drv' failed with e
xit code 1;
       last 10 log lines:
       >     warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
```
