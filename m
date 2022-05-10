From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbspy: 0.11.1 -> 0.12.1
Date: Tue, 10 May 2022 15:13:52 +0000
Message-ID: <172166.c1122528478@nixpkgs.nixlore.dev>
In-Reply-To: <172166@nixpkgs.nixlore.dev>
References: <172166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172166#issuecomment-1122528478
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test logs:
```
running 35 tests
test core::initialize::tests::test_initialize_with_nonexistent_process ... ok
test core::initialize::tests::test_initialize_with_disallowed_process ... FAILED
test core::initialize::tests::test_get_trace_when_process_has_exited ... FAILED
test core::initialize::tests::test_current_thread_address ... FAILED
test core::initialize::tests::test_get_trace ... FAILED
test core::initialize::tests::test_get_exec_trace ... FAILED
test core::ruby_version::tests::test_get_ruby_stack_trace_1_9_3 ... ok
test core::ruby_version::tests::test_get_ruby_stack_trace_2_1_6 ... ok
test core::ruby_version::tests::test_get_ruby_stack_trace_2_5_0 ... ok
test core::ruby_version::tests::test_get_ruby_stack_trace_2_4_0 ... ok
test core::ruby_version::tests::test_get_ruby_stack_trace_2_7_3 ... ok
test core::ruby_version::tests::test_get_ruby_stack_trace_3_1_0 ... ok
test core::ruby_version::tests::test_get_ruby_stack_trace_3_0_2 ... ok
test sampler::tests::test_sample_single_process ... FAILED
test sampler::tests::test_sample_single_process_with_time_limit ... FAILED
test sampler::tests::test_sample_subprocesses ... FAILED
test core::ruby_version::tests::test_get_ruby_stack_trace_3_0_4 ... ok
test ui::callgrind::tests::stats_write ... ok
test ui::callgrind::tests::stats_aggregate ... ok
test ui::flamegraph::tests::test_collapsed ... ok
test ui::flamegraph::tests::test_flamegraph_from_collapsed ... ok
test ui::flamegraph::tests::test_stats ... ok
test ui::summary::tests::stats_by_function ... ok
test ui::summary::tests::stats_by_line_number ... ok
test ui::pprof::test::can_collect_traces_and_write_to_pprof_format ... ok
test core::ruby_version::tests::test_get_ruby_stack_trace_3_0_3 ... ok
test core::ruby_version::tests::test_get_ruby_stack_trace_3_0_0 ... ok
test core::ruby_version::tests::test_get_ruby_stack_trace_2_7_6 ... ok
test core::ruby_version::tests::test_get_ruby_stack_trace_2_7_2 ... ok
test core::ruby_version::tests::test_get_ruby_stack_trace_2_7_4 ... ok
test core::ruby_version::tests::test_get_ruby_stack_trace_2_7_5 ... ok
test core::ruby_version::tests::test_get_ruby_stack_trace_3_0_1 ... ok
test core::ruby_version::tests::test_get_ruby_stack_trace_3_1_2 ... ok
test core::ruby_version::tests::test_get_ruby_stack_trace_3_1_1 ... ok
test core::ruby_version::tests::test_get_ruby_stack_trace_2_1_6_2 ... ok

failures:

---- core::initialize::tests::test_initialize_with_disallowed_process stdout ----
thread 'core::initialize::tests::test_initialize_with_disallowed_process' panicked at 'called `Option::unwrap()` on a `None` value', src/core/initialize.rs:529:14

---- core::initialize::tests::test_get_trace_when_process_has_exited stdout ----
thread 'core::initialize::tests::test_get_trace_when_process_has_exited' panicked at 'failed to execute process: Os { code: 2, kind: NotFound, message: "No such file or directory" }', src/core/process.rs:54:18

---- core::initialize::tests::test_current_thread_address stdout ----
thread 'core::initialize::tests::test_current_thread_address' panicked at 'failed to execute process: Os { code: 2, kind: NotFound, message: "No such file or directory" }', src/core/process.rs:54:18

---- core::initialize::tests::test_get_trace stdout ----
thread 'core::initialize::tests::test_get_trace' panicked at 'failed to execute process: Os { code: 2, kind: NotFound, message: "No such file or directory" }', src/core/process.rs:54:18
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- core::initialize::tests::test_get_exec_trace stdout ----
thread 'core::initialize::tests::test_get_exec_trace' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }', src/core/initialize.rs:591:14

---- sampler::tests::test_sample_single_process stdout ----
thread 'sampler::tests::test_sample_single_process' panicked at 'failed to execute process: Os { code: 2, kind: NotFound, message: "No such file or directory" }', src/core/process.rs:54:18

---- sampler::tests::test_sample_single_process_with_time_limit stdout ----
thread 'sampler::tests::test_sample_single_process_with_time_limit' panicked at 'failed to execute process: Os { code: 2, kind: NotFound, message: "No such file or directory" }', src/core/process.rs:54:18

---- sampler::tests::test_sample_subprocesses stdout ----
thread 'sampler::tests::test_sample_subprocesses' panicked at 'failed to execute process: Os { code: 2, kind: NotFound, message: "No such file or directory" }', src/sampler/mod.rs:383:14


failures:
    core::initialize::tests::test_current_thread_address
    core::initialize::tests::test_get_exec_trace
    core::initialize::tests::test_get_trace
    core::initialize::tests::test_get_trace_when_process_has_exited
    core::initialize::tests::test_initialize_with_disallowed_process
    sampler::tests::test_sample_single_process
    sampler::tests::test_sample_single_process_with_time_limit
    sampler::tests::test_sample_subprocesses

test result: FAILED. 27 passed; 8 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.81s

error: test failed, to rerun pass '--lib'
```
