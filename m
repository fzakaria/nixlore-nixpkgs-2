From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wezterm
Date: Wed, 15 Feb 2023 08:58:11 +0000
Message-ID: <216394.c1430968637@nixpkgs.nixlore.dev>
In-Reply-To: <216394@nixpkgs.nixlore.dev>
References: <216394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216394#issuecomment-1430968637
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this, but mine produces different log though:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/1b76qlrfy1yhdscx5gq28973q3ppc94k-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/c8gzwhhcmmc9a5wmyrix00n1v5mpdsf7-wezterm-20221119-145034-49b9839f-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/wezterm-20221119-145034-49b9839f-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing cargoBuildHook
++ env CC_x86_64-unknown-linux-gnu=/nix/store/l0fvy72hpfdpjjs3dk4112f57x7r3dlm-gcc-wrapper-12.2.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/l0fvy72hpfdpjjs3dk4112f57x7r3dlm-gcc-wrapper-12.2.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/l0fvy72hpfdpjjs3dk4112f57x7r3dlm-gcc-wrapper-12.2.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/l0fvy72hpfdpjjs3dk4112f57x7r3dlm-gcc-wrapper-12.2.0/bin/c++ cargo build -j 12 --target x86_64-unknown-linux-gnu --frozen --release --features=distro-defaults
[0m[0m[1m[32m   Compiling[0m autocfg v1.1.0
[0m[0m[1m[32m   Compiling[0m libc v0.2.137
[0m[0m[1m[32m   Compiling[0m proc-macro2 v1.0.47
[0m[0m[1m[32m   Compiling[0m quote v1.0.21
[0m[0m[1m[32m   Compiling[0m unicode-ident v1.0.5
[0m[0m[1m[32m   Compiling[0m cfg-if v1.0.0
[0m[0m[1m[32m   Compiling[0m syn v1.0.103
[0m[0m[1m[32m   Compiling[0m version_check v0.9.4
[0m[0m[1m[32m   Compiling[0m pkg-config v0.3.26
[0m[0m[1m[32m   Compiling[0m once_cell v1.16.0
[0m[0m[1m[32m   Compiling[0m bitflags v1.3.2
[0m[0m[1m[32m   Compiling[0m memchr v2.5.0
[0m[0m[1m[32m   Compiling[0m log v0.4.17
[0m[0m[1m[32m   Compiling[0m futures-core v0.3.25
[0m[0m[1m[32m   Compiling[0m thiserror v1.0.37
[0m[0m[1m[32m   Compiling[0m serde_derive v1.0.147
[0m[0m[1m[32m   Compiling[0m serde v1.0.147
[0m[0m[1m[32m   Compiling[0m pin-project-lite v0.2.9
[0m[0m[1m[32m   Compiling[0m num-traits v0.2.15
[0m[0m[1m[32m   Compiling[0m smallvec v1.10.0
[0m[0m[1m[32m   Compiling[0m scopeguard v1.1.0
[0m[0m[1m[32m   Compiling[0m memoffset v0.6.5
[0m[0m[1m[32m   Compiling[0m crossbeam-utils v0.8.12
[0m[0m[1m[32m   Compiling[0m futures-io v0.3.25
[0m[0m[1m[32m   Compiling[0m ahash v0.7.6
[0m[0m[1m[32m   Compiling[0m futures-sink v0.3.25
[0m[0m[1m[32m   Compiling[0m jobserver v0.1.25
[0m[0m[1m[32m   Compiling[0m lock_api v0.4.9
[0m[0m[1m[32m   Compiling[0m slab v0.4.7
[0m[0m[1m[32m   Compiling[0m cc v1.0.76
[0m[0m[1m[32m   Compiling[0m siphasher v0.3.10
[0m[0m[1m[32m   Compiling[0m lazy_static v1.4.0
[0m[0m[1m[32m   Compiling[0m typenum v1.15.0
[0m[0m[1m[32m   Compiling[0m num-integer v0.1.45
[0m[0m[1m[32m   Compiling[0m pin-utils v0.1.0
[0m[0m[1m[32m   Compiling[0m futures-channel v0.3.25
[0m[0m[1m[32m   Compiling[0m adler v1.0.2
thread 'rustc' panicked at 'index out of bounds: the len is 20 but the index is 32767', compiler/rustc_metadata/src/creader.rs:151:21
stack backtrace:
   0:     0x7ffff3bff359 - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::hc3295717f362dffd
   1:     0x7ffff3c8b79e - core::fmt::write::h3fb106f148721ced
   2:     0x7ffff3c2a095 - std::io::Write::write_fmt::hcd3b3704b0c53d27
   3:     0x7ffff3bff115 - std::sys_common::backtrace::print::hbd6a7285aab48741
   4:     0x7ffff3c424bf - std::panicking::default_hook::{{closure}}::h0f72cdacd638214c
   5:     0x7ffff3c421e5 - std::panicking::default_hook::hac258dc5dca473a9
   6:     0x7ffff445a086 - rustc_driver[c09a70002158a955]::DEFAULT_HOOK::{closure#0}::{closure#0}
   7:     0x7ffff3c42c50 - std::panicking::rust_panic_with_hook::h2e8c0695c388bdee
   8:     0x7ffff3bff6c9 - std::panicking::begin_panic_handler::{{closure}}::h192eca38cc2c43d2
   9:     0x7ffff3bff4ac - std::sys_common::backtrace::__rust_end_short_backtrace::ha89f9e1a3bce7ed6
  10:     0x7ffff3c427b2 - rust_begin_unwind
  11:     0x7ffff3be1b33 - core::panicking::panic_fmt::h35982a44ff3b9a81
  12:     0x7ffff3be1c82 - core::panicking::panic_bounds_check::hf92d6b5545de5d64
  13:     0x7ffff625b8bd - rustc_metadata[3b9d96e129995acf]::rmeta::decoder::cstore_impl::provide_extern::opt_def_kind
  14:     0x7ffff5c02d8f - rustc_query_system[f938c66800b145aa]::query::plumbing::try_execute_query::<rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt, rustc_query_system[f938c66800b145aa]::query::caches::DefaultCache<rustc_span[1f697eaa32d4fea0]::def_id::DefId, core[4dfd801f845443bb]::option::Option<rustc_hir[b201fceb171436b0]::def::DefKind>>>
  15:     0x7ffff5d3666c - rustc_query_system[f938c66800b145aa]::query::plumbing::get_query::<rustc_query_impl[9636e4a8e1cd205a]::queries::opt_def_kind, rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt>
  16:     0x7ffff6a88ef9 - <rustc_middle[ee1ca300056c49d7]::ty::context::TyCtxt>::def_kind::<rustc_span[1f697eaa32d4fea0]::def_id::DefId>
  17:     0x7ffff6a8ae86 - <rustc_middle[ee1ca300056c49d7]::ty::context::TyCtxt>::is_trait_alias
  18:     0x7ffff68d0f2c - <rustc_trait_selection[5bf9a55d0a761d50]::traits::select::SelectionContext>::assemble_candidates
  19:     0x7ffff68cc054 - <rustc_trait_selection[5bf9a55d0a761d50]::traits::select::SelectionContext>::candidate_from_obligation_no_cache
  20:     0x7ffff672015e - <rustc_query_system[f938c66800b145aa]::dep_graph::graph::DepGraph<rustc_middle[ee1ca300056c49d7]::dep_graph::dep_node::DepKind>>::with_anon_task::<rustc_middle[ee1ca300056c49d7]::ty::context::TyCtxt, <rustc_trait_selection[5bf9a55d0a761d50]::traits::select::SelectionContext>::in_task<<rustc_trait_selection[5bf9a55d0a761d50]::traits::select::SelectionContext>::candidate_from_obligation::{closure#0}::{closure#0}, core[4dfd801f845443bb]::result::Result<core[4dfd801f845443bb]::option::Option<rustc_middle[ee1ca300056c49d7]::traits::select::SelectionCandidate>, rustc_middle[ee1ca300056c49d7]::traits::SelectionError>>::{closure#0}, core[4dfd801f845443bb]::result::Result<core[4dfd801f845443bb]::option::Option<rustc_middle[ee1ca300056c49d7]::traits::select::SelectionCandidate>, rustc_middle[ee1ca300056c49d7]::traits::SelectionError>>
  21:     0x7ffff68db387 - <rustc_trait_selection[5bf9a55d0a761d50]::traits::select::SelectionContext>::candidate_from_obligation
  22:     0x7ffff68cbeb6 - <rustc_trait_selection[5bf9a55d0a761d50]::traits::select::SelectionContext>::select_from_obligation
  23:     0x7ffff68daf2f - <rustc_trait_selection[5bf9a55d0a761d50]::traits::select::SelectionContext>::select
  24:     0x7ffff674eec9 - <rustc_trait_selection[5bf9a55d0a761d50]::traits::fulfill::FulfillProcessor>::process_trait_obligation
  25:     0x7ffff674e056 - <rustc_trait_selection[5bf9a55d0a761d50]::traits::fulfill::FulfillProcessor as rustc_data_structures[8b1be38ba514eb62]::obligation_forest::ObligationProcessor>::process_obligation
  26:     0x7ffff67e1fa3 - <rustc_data_structures[8b1be38ba514eb62]::obligation_forest::ObligationForest<rustc_trait_selection[5bf9a55d0a761d50]::traits::fulfill::PendingPredicateObligation>>::process_obligations::<rustc_trait_selection[5bf9a55d0a761d50]::traits::fulfill::FulfillProcessor>
  27:     0x7ffff674b56b - <rustc_trait_selection[5bf9a55d0a761d50]::traits::fulfill::FulfillmentContext as rustc_infer[33a0ec06fba4bdfe]::traits::engine::TraitEngine>::select_where_possible
  28:     0x7ffff47c4bc4 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_argument_types
  29:     0x7ffff47c3c71 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_method_argument_types
  30:     0x7ffff481805f - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_kind
  31:     0x7ffff47b39c2 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_with_expectation_and_args
  32:     0x7ffff47c4ee7 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_argument_types
  33:     0x7ffff47a2856 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::confirm_builtin_call
  34:     0x7ffff479f71a - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_call
  35:     0x7ffff4814466 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_kind
  36:     0x7ffff47b39c2 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_with_expectation_and_args
  37:     0x7ffff480d763 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_match::{closure#0}
  38:     0x7ffff4814433 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_kind
  39:     0x7ffff47b39c2 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_with_expectation_and_args
  40:     0x7ffff4813f5e - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_kind
  41:     0x7ffff47b39c2 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_with_expectation_and_args
  42:     0x7ffff47cd3fa - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_block_with_expected
  43:     0x7ffff48147f6 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_kind
  44:     0x7ffff47b39c2 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_with_expectation_and_args
  45:     0x7ffff47b5351 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_return_expr
  46:     0x7ffff4891a8e - rustc_hir_typeck[1f83a6912c8e11b2]::check::check_fn
  47:     0x7ffff4946af7 - <rustc_hir_typeck[1f83a6912c8e11b2]::inherited::InheritedBuilder>::enter::<rustc_hir_typeck[1f83a6912c8e11b2]::typeck_with_fallback<rustc_hir_typeck[1f83a6912c8e11b2]::typeck::{closure#0}>::{closure#0}::{closure#1}, &rustc_middle[ee1ca300056c49d7]::ty::context::TypeckResults>
  48:     0x7ffff4992f16 - rustc_hir_typeck[1f83a6912c8e11b2]::typeck
  49:     0x7ffff5cbeff4 - rustc_query_system[f938c66800b145aa]::query::plumbing::try_execute_query::<rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt, rustc_query_system[f938c66800b145aa]::query::caches::VecCache<rustc_span[1f697eaa32d4fea0]::def_id::LocalDefId, &rustc_middle[ee1ca300056c49d7]::ty::context::TypeckResults>>
  50:     0x7ffff5d4a0e7 - rustc_query_system[f938c66800b145aa]::query::plumbing::get_query::<rustc_query_impl[9636e4a8e1cd205a]::queries::typeck, rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt>
  51:     0x7ffff48974b1 - std[91269fbb7d857310]::panicking::try::<(), core[4dfd801f845443bb]::panic::unwind_safe::AssertUnwindSafe<rustc_data_structures[8b1be38ba514eb62]::sync::par_for_each_in<&[rustc_span[1f697eaa32d4fea0]::def_id::LocalDefId], <rustc_middle[ee1ca300056c49d7]::hir::map::Map>::par_body_owners<rustc_hir_typeck[1f83a6912c8e11b2]::typeck_item_bodies::{closure#0}>::{closure#0}>::{closure#0}::{closure#0}>>
  52:     0x7ffff4897397 - rustc_data_structures[8b1be38ba514eb62]::sync::par_for_each_in::<&[rustc_span[1f697eaa32d4fea0]::def_id::LocalDefId], <rustc_middle[ee1ca300056c49d7]::hir::map::Map>::par_body_owners<rustc_hir_typeck[1f83a6912c8e11b2]::typeck_item_bodies::{closure#0}>::{closure#0}>
  53:     0x7ffff49927fc - rustc_hir_typeck[1f83a6912c8e11b2]::typeck_item_bodies
  54:     0x7ffff5c96e28 - rustc_query_system[f938c66800b145aa]::query::plumbing::try_execute_query::<rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt, rustc_query_system[f938c66800b145aa]::query::caches::DefaultCache<(), ()>>
  55:     0x7ffff5d3db19 - rustc_query_system[f938c66800b145aa]::query::plumbing::get_query::<rustc_query_impl[9636e4a8e1cd205a]::queries::typeck_item_bodies, rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt>
  56:     0x7ffff4a83e88 - <rustc_session[afb8b6b66833ae83]::session::Session>::time::<(), rustc_hir_analysis[2bfdcb7e7071a9b]::check_crate::{closure#7}>
  57:     0x7ffff4b0e1d7 - rustc_hir_analysis[2bfdcb7e7071a9b]::check_crate
  58:     0x7ffff45726c4 - rustc_interface[d3bb0c7ed98dd194]::passes::analysis
  59:     0x7ffff5c85bd5 - rustc_query_system[f938c66800b145aa]::query::plumbing::try_execute_query::<rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt, rustc_query_system[f938c66800b145aa]::query::caches::DefaultCache<(), core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>>>
  60:     0x7ffff5d4a479 - rustc_query_system[f938c66800b145aa]::query::plumbing::get_query::<rustc_query_impl[9636e4a8e1cd205a]::queries::analysis, rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt>
  61:     0x7ffff4468df7 - <rustc_interface[d3bb0c7ed98dd194]::passes::QueryContext>::enter::<rustc_driver[c09a70002158a955]::run_compiler::{closure#1}::{closure#2}::{closure#2}, core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>>
  62:     0x7ffff4421784 - <rustc_interface[d3bb0c7ed98dd194]::interface::Compiler>::enter::<rustc_driver[c09a70002158a955]::run_compiler::{closure#1}::{closure#2}, core[4dfd801f845443bb]::result::Result<core[4dfd801f845443bb]::option::Option<rustc_interface[d3bb0c7ed98dd194]::queries::Linker>, rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>>
  63:     0x7ffff44453f9 - rustc_span[1f697eaa32d4fea0]::with_source_map::<core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>, rustc_interface[d3bb0c7ed98dd194]::interface::run_compiler<core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>, rustc_driver[c09a70002158a955]::run_compiler::{closure#1}>::{closure#0}::{closure#0}>
  64:     0x7ffff44185cb - <scoped_tls[c556a5352fc42509]::ScopedKey<rustc_span[1f697eaa32d4fea0]::SessionGlobals>>::set::<rustc_interface[d3bb0c7ed98dd194]::interface::run_compiler<core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>, rustc_driver[c09a70002158a955]::run_compiler::{closure#1}>::{closure#0}, core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>>
  65:     0x7ffff44771c0 - std[91269fbb7d857310]::sys_common::backtrace::__rust_begin_short_backtrace::<rustc_interface[d3bb0c7ed98dd194]::util::run_in_thread_pool_with_globals<rustc_interface[d3bb0c7ed98dd194]::interface::run_compiler<core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>, rustc_driver[c09a70002158a955]::run_compiler::{closure#1}>::{closure#0}, core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>>::{closure#0}::{closure#0}, core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>>
  66:     0x7ffff44619ad - <<std[91269fbb7d857310]::thread::Builder>::spawn_unchecked_<rustc_interface[d3bb0c7ed98dd194]::util::run_in_thread_pool_with_globals<rustc_interface[d3bb0c7ed98dd194]::interface::run_compiler<core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>, rustc_driver[c09a70002158a955]::run_compiler::{closure#1}>::{closure#0}, core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>>::{closure#0}::{closure#0}, core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>>::{closure#1} as core[4dfd801f845443bb]::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
  67:     0x7ffff3c0d2e3 - std::sys::unix::thread::Thread::new::thread_start::h639fe21ed802ef53
  68:     0x7ffff39ece86 - start_thread
  69:     0x7ffff3a73d30 - clone3
  70:                0x0 - <unknown>

error: internal compiler error: unexpected panic

note: the compiler unexpectedly panicked. this is a bug.

note: we would appreciate a bug report: https://github.com/rust-lang/rust/issues/new?labels=C-bug%2C+I-ICE%2C+T-compiler&template=ice.md

note: rustc 1.67.0 (fc594f156 2023-01-24) (built from a source tarball) running on x86_64-unknown-linux-gnu

note: compiler flags: --crate-type lib -C opt-level=3 -C embed-bitcode=no -C linker=/nix/store/l0fvy72hpfdpjjs3dk4112f57x7r3dlm-gcc-wrapper-12.2.0/bin/cc -C target-feature=-crt-static

note: some of the compiler flags provided by cargo are hidden

query stack during panic:
thread 'rustc' panicked at 'index out of bounds: the len is 20 but the index is 32767', compiler/rustc_metadata/src/creader.rs:151:21
stack backtrace:
   0:     0x7ffff3bff359 - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::hc3295717f362dffd
   1:     0x7ffff3c8b79e - core::fmt::write::h3fb106f148721ced
   2:     0x7ffff3c2a095 - std::io::Write::write_fmt::hcd3b3704b0c53d27
   3:     0x7ffff3bff115 - std::sys_common::backtrace::print::hbd6a7285aab48741
   4:     0x7ffff3c424bf - std::panicking::default_hook::{{closure}}::h0f72cdacd638214c
   5:     0x7ffff3c421e5 - std::panicking::default_hook::hac258dc5dca473a9
   6:     0x7ffff445a086 - rustc_driver[c09a70002158a955]::DEFAULT_HOOK::{closure#0}::{closure#0}
   7:     0x7ffff3c42c50 - std::panicking::rust_panic_with_hook::h2e8c0695c388bdee
   8:     0x7ffff3bff6c9 - std::panicking::begin_panic_handler::{{closure}}::h192eca38cc2c43d2
   9:     0x7ffff3bff4ac - std::sys_common::backtrace::__rust_end_short_backtrace::ha89f9e1a3bce7ed6
  10:     0x7ffff3c427b2 - rust_begin_unwind
  11:     0x7ffff3be1b33 - core::panicking::panic_fmt::h35982a44ff3b9a81
  12:     0x7ffff3be1c82 - core::panicking::panic_bounds_check::hf92d6b5545de5d64
  13:     0x7ffff61a763d - <rustc_metadata[3b9d96e129995acf]::creader::CStore as rustc_session[afb8b6b66833ae83]::cstore::CrateStore>::def_key
  14:     0x7ffff6ae0b8d - rustc_middle[ee1ca300056c49d7]::ty::print::pretty::guess_def_namespace
  15:     0x7ffff6bc0a8f - rustc_middle[ee1ca300056c49d7]::query::descs::opt_def_kind
  16:     0x7ffff5b58e69 - rustc_query_impl[9636e4a8e1cd205a]::plumbing::create_query_frame::<rustc_span[1f697eaa32d4fea0]::def_id::DefId>
  17:     0x7ffff5b23fbd - <rustc_query_impl[9636e4a8e1cd205a]::query_structs::opt_def_kind::{closure#0} as core[4dfd801f845443bb]::ops::function::FnOnce<(rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt, &mut std[91269fbb7d857310]::collections::hash::map::HashMap<rustc_query_system[f938c66800b145aa]::query::job::QueryJobId, rustc_query_system[f938c66800b145aa]::query::job::QueryJobInfo, core[4dfd801f845443bb]::hash::BuildHasherDefault<rustc_hash[b34309823de829e5]::FxHasher>>)>>::call_once
  18:     0x7ffff5b57939 - <rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt>::try_print_query_stack
  19:     0x7ffff45521ef - rustc_interface[d3bb0c7ed98dd194]::interface::try_print_query_stack
  20:     0x7ffff445aeca - rustc_driver[c09a70002158a955]::report_ice
  21:     0x7ffff3c42c50 - std::panicking::rust_panic_with_hook::h2e8c0695c388bdee
  22:     0x7ffff3bff6c9 - std::panicking::begin_panic_handler::{{closure}}::h192eca38cc2c43d2
  23:     0x7ffff3bff4ac - std::sys_common::backtrace::__rust_end_short_backtrace::ha89f9e1a3bce7ed6
  24:     0x7ffff3c427b2 - rust_begin_unwind
  25:     0x7ffff3be1b33 - core::panicking::panic_fmt::h35982a44ff3b9a81
  26:     0x7ffff3be1c82 - core::panicking::panic_bounds_check::hf92d6b5545de5d64
  27:     0x7ffff625b8bd - rustc_metadata[3b9d96e129995acf]::rmeta::decoder::cstore_impl::provide_extern::opt_def_kind
  28:     0x7ffff5c02d8f - rustc_query_system[f938c66800b145aa]::query::plumbing::try_execute_query::<rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt, rustc_query_system[f938c66800b145aa]::query::caches::DefaultCache<rustc_span[1f697eaa32d4fea0]::def_id::DefId, core[4dfd801f845443bb]::option::Option<rustc_hir[b201fceb171436b0]::def::DefKind>>>
  29:     0x7ffff5d3666c - rustc_query_system[f938c66800b145aa]::query::plumbing::get_query::<rustc_query_impl[9636e4a8e1cd205a]::queries::opt_def_kind, rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt>
  30:     0x7ffff6a88ef9 - <rustc_middle[ee1ca300056c49d7]::ty::context::TyCtxt>::def_kind::<rustc_span[1f697eaa32d4fea0]::def_id::DefId>
  31:     0x7ffff6a8ae86 - <rustc_middle[ee1ca300056c49d7]::ty::context::TyCtxt>::is_trait_alias
  32:     0x7ffff68d0f2c - <rustc_trait_selection[5bf9a55d0a761d50]::traits::select::SelectionContext>::assemble_candidates
  33:     0x7ffff68cc054 - <rustc_trait_selection[5bf9a55d0a761d50]::traits::select::SelectionContext>::candidate_from_obligation_no_cache
  34:     0x7ffff672015e - <rustc_query_system[f938c66800b145aa]::dep_graph::graph::DepGraph<rustc_middle[ee1ca300056c49d7]::dep_graph::dep_node::DepKind>>::with_anon_task::<rustc_middle[ee1ca300056c49d7]::ty::context::TyCtxt, <rustc_trait_selection[5bf9a55d0a761d50]::traits::select::SelectionContext>::in_task<<rustc_trait_selection[5bf9a55d0a761d50]::traits::select::SelectionContext>::candidate_from_obligation::{closure#0}::{closure#0}, core[4dfd801f845443bb]::result::Result<core[4dfd801f845443bb]::option::Option<rustc_middle[ee1ca300056c49d7]::traits::select::SelectionCandidate>, rustc_middle[ee1ca300056c49d7]::traits::SelectionError>>::{closure#0}, core[4dfd801f845443bb]::result::Result<core[4dfd801f845443bb]::option::Option<rustc_middle[ee1ca300056c49d7]::traits::select::SelectionCandidate>, rustc_middle[ee1ca300056c49d7]::traits::SelectionError>>
  35:     0x7ffff68db387 - <rustc_trait_selection[5bf9a55d0a761d50]::traits::select::SelectionContext>::candidate_from_obligation
  36:     0x7ffff68cbeb6 - <rustc_trait_selection[5bf9a55d0a761d50]::traits::select::SelectionContext>::select_from_obligation
  37:     0x7ffff68daf2f - <rustc_trait_selection[5bf9a55d0a761d50]::traits::select::SelectionContext>::select
  38:     0x7ffff674eec9 - <rustc_trait_selection[5bf9a55d0a761d50]::traits::fulfill::FulfillProcessor>::process_trait_obligation
  39:     0x7ffff674e056 - <rustc_trait_selection[5bf9a55d0a761d50]::traits::fulfill::FulfillProcessor as rustc_data_structures[8b1be38ba514eb62]::obligation_forest::ObligationProcessor>::process_obligation
  40:     0x7ffff67e1fa3 - <rustc_data_structures[8b1be38ba514eb62]::obligation_forest::ObligationForest<rustc_trait_selection[5bf9a55d0a761d50]::traits::fulfill::PendingPredicateObligation>>::process_obligations::<rustc_trait_selection[5bf9a55d0a761d50]::traits::fulfill::FulfillProcessor>
  41:     0x7ffff674b56b - <rustc_trait_selection[5bf9a55d0a761d50]::traits::fulfill::FulfillmentContext as rustc_infer[33a0ec06fba4bdfe]::traits::engine::TraitEngine>::select_where_possible
  42:     0x7ffff47c4bc4 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_argument_types
  43:     0x7ffff47c3c71 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_method_argument_types
  44:     0x7ffff481805f - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_kind
  45:     0x7ffff47b39c2 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_with_expectation_and_args
  46:     0x7ffff47c4ee7 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_argument_types
  47:     0x7ffff47a2856 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::confirm_builtin_call
  48:     0x7ffff479f71a - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_call
  49:     0x7ffff4814466 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_kind
  50:     0x7ffff47b39c2 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_with_expectation_and_args
  51:     0x7ffff480d763 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_match::{closure#0}
  52:     0x7ffff4814433 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_kind
  53:     0x7ffff47b39c2 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_with_expectation_and_args
  54:     0x7ffff4813f5e - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_kind
  55:     0x7ffff47b39c2 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_with_expectation_and_args
  56:     0x7ffff47cd3fa - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_block_with_expected
  57:     0x7ffff48147f6 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_kind
  58:     0x7ffff47b39c2 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_expr_with_expectation_and_args
  59:     0x7ffff47b5351 - <rustc_hir_typeck[1f83a6912c8e11b2]::fn_ctxt::FnCtxt>::check_return_expr
  60:     0x7ffff4891a8e - rustc_hir_typeck[1f83a6912c8e11b2]::check::check_fn
  61:     0x7ffff4946af7 - <rustc_hir_typeck[1f83a6912c8e11b2]::inherited::InheritedBuilder>::enter::<rustc_hir_typeck[1f83a6912c8e11b2]::typeck_with_fallback<rustc_hir_typeck[1f83a6912c8e11b2]::typeck::{closure#0}>::{closure#0}::{closure#1}, &rustc_middle[ee1ca300056c49d7]::ty::context::TypeckResults>
  62:     0x7ffff4992f16 - rustc_hir_typeck[1f83a6912c8e11b2]::typeck
  63:     0x7ffff5cbeff4 - rustc_query_system[f938c66800b145aa]::query::plumbing::try_execute_query::<rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt, rustc_query_system[f938c66800b145aa]::query::caches::VecCache<rustc_span[1f697eaa32d4fea0]::def_id::LocalDefId, &rustc_middle[ee1ca300056c49d7]::ty::context::TypeckResults>>
  64:     0x7ffff5d4a0e7 - rustc_query_system[f938c66800b145aa]::query::plumbing::get_query::<rustc_query_impl[9636e4a8e1cd205a]::queries::typeck, rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt>
  65:     0x7ffff48974b1 - std[91269fbb7d857310]::panicking::try::<(), core[4dfd801f845443bb]::panic::unwind_safe::AssertUnwindSafe<rustc_data_structures[8b1be38ba514eb62]::sync::par_for_each_in<&[rustc_span[1f697eaa32d4fea0]::def_id::LocalDefId], <rustc_middle[ee1ca300056c49d7]::hir::map::Map>::par_body_owners<rustc_hir_typeck[1f83a6912c8e11b2]::typeck_item_bodies::{closure#0}>::{closure#0}>::{closure#0}::{closure#0}>>
  66:     0x7ffff4897397 - rustc_data_structures[8b1be38ba514eb62]::sync::par_for_each_in::<&[rustc_span[1f697eaa32d4fea0]::def_id::LocalDefId], <rustc_middle[ee1ca300056c49d7]::hir::map::Map>::par_body_owners<rustc_hir_typeck[1f83a6912c8e11b2]::typeck_item_bodies::{closure#0}>::{closure#0}>
  67:     0x7ffff49927fc - rustc_hir_typeck[1f83a6912c8e11b2]::typeck_item_bodies
  68:     0x7ffff5c96e28 - rustc_query_system[f938c66800b145aa]::query::plumbing::try_execute_query::<rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt, rustc_query_system[f938c66800b145aa]::query::caches::DefaultCache<(), ()>>
  69:     0x7ffff5d3db19 - rustc_query_system[f938c66800b145aa]::query::plumbing::get_query::<rustc_query_impl[9636e4a8e1cd205a]::queries::typeck_item_bodies, rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt>
  70:     0x7ffff4a83e88 - <rustc_session[afb8b6b66833ae83]::session::Session>::time::<(), rustc_hir_analysis[2bfdcb7e7071a9b]::check_crate::{closure#7}>
  71:     0x7ffff4b0e1d7 - rustc_hir_analysis[2bfdcb7e7071a9b]::check_crate
  72:     0x7ffff45726c4 - rustc_interface[d3bb0c7ed98dd194]::passes::analysis
  73:     0x7ffff5c85bd5 - rustc_query_system[f938c66800b145aa]::query::plumbing::try_execute_query::<rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt, rustc_query_system[f938c66800b145aa]::query::caches::DefaultCache<(), core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>>>
  74:     0x7ffff5d4a479 - rustc_query_system[f938c66800b145aa]::query::plumbing::get_query::<rustc_query_impl[9636e4a8e1cd205a]::queries::analysis, rustc_query_impl[9636e4a8e1cd205a]::plumbing::QueryCtxt>
  75:     0x7ffff4468df7 - <rustc_interface[d3bb0c7ed98dd194]::passes::QueryContext>::enter::<rustc_driver[c09a70002158a955]::run_compiler::{closure#1}::{closure#2}::{closure#2}, core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>>
  76:     0x7ffff4421784 - <rustc_interface[d3bb0c7ed98dd194]::interface::Compiler>::enter::<rustc_driver[c09a70002158a955]::run_compiler::{closure#1}::{closure#2}, core[4dfd801f845443bb]::result::Result<core[4dfd801f845443bb]::option::Option<rustc_interface[d3bb0c7ed98dd194]::queries::Linker>, rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>>
  77:     0x7ffff44453f9 - rustc_span[1f697eaa32d4fea0]::with_source_map::<core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>, rustc_interface[d3bb0c7ed98dd194]::interface::run_compiler<core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>, rustc_driver[c09a70002158a955]::run_compiler::{closure#1}>::{closure#0}::{closure#0}>
  78:     0x7ffff44185cb - <scoped_tls[c556a5352fc42509]::ScopedKey<rustc_span[1f697eaa32d4fea0]::SessionGlobals>>::set::<rustc_interface[d3bb0c7ed98dd194]::interface::run_compiler<core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>, rustc_driver[c09a70002158a955]::run_compiler::{closure#1}>::{closure#0}, core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>>
  79:     0x7ffff44771c0 - std[91269fbb7d857310]::sys_common::backtrace::__rust_begin_short_backtrace::<rustc_interface[d3bb0c7ed98dd194]::util::run_in_thread_pool_with_globals<rustc_interface[d3bb0c7ed98dd194]::interface::run_compiler<core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>, rustc_driver[c09a70002158a955]::run_compiler::{closure#1}>::{closure#0}, core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>>::{closure#0}::{closure#0}, core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>>
  80:     0x7ffff44619ad - <<std[91269fbb7d857310]::thread::Builder>::spawn_unchecked_<rustc_interface[d3bb0c7ed98dd194]::util::run_in_thread_pool_with_globals<rustc_interface[d3bb0c7ed98dd194]::interface::run_compiler<core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>, rustc_driver[c09a70002158a955]::run_compiler::{closure#1}>::{closure#0}, core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>>::{closure#0}::{closure#0}, core[4dfd801f845443bb]::result::Result<(), rustc_errors[3a68704c2d3f4a8d]::ErrorGuaranteed>>::{closure#1} as core[4dfd801f845443bb]::ops::function::FnOnce<()>>::call_once::{shim:vtable#0}
  81:     0x7ffff3c0d2e3 - std::sys::unix::thread::Thread::new::thread_start::h639fe21ed802ef53
  82:     0x7ffff39ece86 - start_thread
  83:     0x7ffff3a73d30 - clone3
  84:                0x0 - <unknown>

error: internal compiler error: unexpected panic

note: the compiler unexpectedly panicked. this is a bug.

note: we would appreciate a bug report: https://github.com/rust-lang/rust/issues/new?labels=C-bug%2C+I-ICE%2C+T-compiler&template=ice.md

note: rustc 1.67.0 (fc594f156 2023-01-24) (built from a source tarball) running on x86_64-unknown-linux-gnu

note: compiler flags: --crate-type lib -C opt-level=3 -C embed-bitcode=no -C linker=/nix/store/l0fvy72hpfdpjjs3dk4112f57x7r3dlm-gcc-wrapper-12.2.0/bin/cc -C target-feature=-crt-static

note: some of the compiler flags provided by cargo are hidden

query stack during panic:
end of query stack
thread panicked while panicking. aborting.
[0m[0m[1m[31merror[0m[1m:[0m could not compile `slab`

Caused by:
  process didn't exit successfully: `rustc --crate-name slab --edition=2018 /build/wezterm-20221119-145034-49b9839f-vendor.tar.gz/slab/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C embed-bitcode=no --cfg 'feature="default"' --cfg 'feature="std"' -C metadata=8d1f4c20d9302ae7 -C extra-filename=-8d1f4c20d9302ae7 --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/l0fvy72hpfdpjjs3dk4112f57x7r3dlm-gcc-wrapper-12.2.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --cap-lints allow -C target-feature=-crt-static` (signal: 6, SIGABRT: process abort signal)
[0m[0m[1m[33mwarning[0m[1m:[0m build failed, waiting for other jobs to finish...
```
