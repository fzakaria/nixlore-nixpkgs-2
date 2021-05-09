From: "youssefhabri" <youssefhabri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug in the current rust-analyzer in the unstable channel
Date: Sun, 09 May 2021 20:29:18 +0000
Message-ID: <122386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122386
X-GitHub-Login: youssefhabri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There seems to be a bug currently with the `rust-analyzer` package in the unstable channel.
It seems like it was fixed in later versions. So, this bug report is intended to shed light on it, in the hopes that it gets updated.

Right now, rust-analyzer will produce the following error (in version 2021-04-19):
```
thread '<unnamed>' panicked at 'Internal error, cycle detected:

DatabaseKeyIndex { group_index: 7, query_index: 12, key_index: 371 }
DatabaseKeyIndex { group_index: 7, query_index: 9, key_index: 45 }
', /build/rust-analyzer-unwrapped-2021-04-19-vendor.tar.gz/salsa/src/lib.rs:490:48
stack backtrace:
   0: rust_begin_unwind
   1: std::panicking::begin_panic_fmt
   2: salsa::QueryTable<Q>::get::{{closure}}
   3: <DB as hir_ty::db::HirDatabase>::generic_defaults::__shim
   4: hir_ty::lower::TyLoweringContext::substs_from_path_segment
   5: hir_ty::lower::TyLoweringContext::lower_trait_ref_from_path
   6: hir_ty::lower::TyLoweringContext::lower_type_bound
   7: hir_ty::lower::TyLoweringContext::lower_where_predicate
   8: <core::iter::adapters::flatten::FlatMap<I,U,F> as core::iter::traits::iterator::Iterator>::next
   9: <alloc::vec::Vec<T> as alloc::vec::spec_from_iter::SpecFromIter<T,I>>::from_iter
  10: hir_ty::lower::generic_predicates_for_param_query
  11: salsa::runtime::Runtime::execute_query_implementation
  12: salsa::derived::slot::Slot<Q,MP>::read_upgrade
  13: salsa::derived::slot::Slot<Q,MP>::read
  14: <salsa::derived::DerivedStorage<Q,MP> as salsa::plumbing::QueryStorageOps<Q>>::try_fetch
  15: <DB as hir_ty::db::HirDatabase>::generic_predicates_for_param::__shim
  16: hir_ty::utils::all_super_trait_refs
  17: hir_ty::utils::associated_type_by_name_including_super_traits
  18: hir_ty::lower::TyLoweringContext::lower_partly_resolved_path
  19: hir_ty::lower::TyLoweringContext::lower_ty_ext
  20: core::ops::function::impls::<impl core::ops::function::FnOnce<A> for &mut F>::call_once
  21: <core::iter::adapters::map::Map<I,F> as core::iter::traits::iterator::Iterator>::next
  22: <alloc::vec::Vec<T> as alloc::vec::spec_from_iter::SpecFromIter<T,I>>::from_iter
  23: hir_ty::lower::generic_defaults_query
  24: salsa::runtime::Runtime::execute_query_implementation
  25: salsa::derived::slot::Slot<Q,MP>::read_upgrade
  26: salsa::derived::slot::Slot<Q,MP>::read
  27: <salsa::derived::DerivedStorage<Q,MP> as salsa::plumbing::QueryStorageOps<Q>>::try_fetch
  28: <DB as hir_ty::db::HirDatabase>::generic_defaults::__shim
  29: hir_ty::lower::TyLoweringContext::substs_from_path_segment
  30: hir_ty::lower::TyLoweringContext::lower_trait_ref_from_path
  31: hir_ty::lower::impl_trait_query
  32: salsa::runtime::Runtime::execute_query_implementation
  33: salsa::derived::slot::Slot<Q,MP>::read_upgrade
  34: salsa::derived::slot::Slot<Q,MP>::read
  35: <salsa::derived::DerivedStorage<Q,MP> as salsa::plumbing::QueryStorageOps<Q>>::try_fetch
  36: <DB as hir_ty::db::HirDatabase>::impl_trait::__shim
  37: <DB as hir_ty::db::HirDatabase>::impl_trait
  38: hir_ty::method_resolution::TraitImpls::trait_impls_in_crate_query::collect_def_map
  39: hir_ty::method_resolution::TraitImpls::trait_impls_in_crate_query
  40: salsa::runtime::Runtime::execute_query_implementation
  41: salsa::derived::slot::Slot<Q,MP>::read_upgrade
  42: salsa::derived::slot::Slot<Q,MP>::read
  43: <salsa::derived::DerivedStorage<Q,MP> as salsa::plumbing::QueryStorageOps<Q>>::try_fetch
  44: <DB as hir_ty::db::HirDatabase>::trait_impls_in_crate::__shim
  45: hir_ty::method_resolution::TraitImpls::trait_impls_in_deps_query
  46: salsa::runtime::Runtime::execute_query_implementation
  47: salsa::derived::slot::Slot<Q,MP>::read_upgrade
  48: salsa::derived::slot::Slot<Q,MP>::read
  49: <salsa::derived::DerivedStorage<Q,MP> as salsa::plumbing::QueryStorageOps<Q>>::try_fetch
  50: <DB as hir_ty::db::HirDatabase>::trait_impls_in_deps::__shim
  51: hir_ty::chalk_db::<impl chalk_solve::RustIrDatabase<hir_ty::interner::Interner> for hir_ty::traits::ChalkContext>::impls_for_trait
  52: chalk_solve::clauses::program_clauses_that_could_match
  53: chalk_recursive::recursive::Solver<I>::solve_new_subgoal
  54: <chalk_recursive::recursive::Solver<I> as chalk_recursive::solve::SolveDatabase<I>>::solve_goal
  55: <chalk_recursive::recursive::RecursiveSolver<I> as chalk_solve::solve::Solver<I>>::solve_limited
  56: hir_ty::traits::trait_solve_query
  57: salsa::runtime::Runtime::execute_query_implementation
  58: salsa::derived::slot::Slot<Q,MP>::read_upgrade
  59: salsa::derived::slot::Slot<Q,MP>::read
  60: <salsa::derived::DerivedStorage<Q,MP> as salsa::plumbing::QueryStorageOps<Q>>::try_fetch
  61: <DB as hir_ty::db::HirDatabase>::trait_solve_query::__shim
  62: <DB as hir_ty::db::HirDatabase>::trait_solve_query
  63: hir_ty::db::trait_solve_wait
  64: <DB as hir_ty::db::HirDatabase>::trait_solve
  65: hir_ty::autoderef::deref
  66: core::iter::traits::iterator::Iterator::find_map
  67: hir_ty::infer::expr::<impl hir_ty::infer::InferenceContext>::infer_expr_inner
  68: hir_ty::infer::expr::<impl hir_ty::infer::InferenceContext>::infer_expr
  69: hir_ty::infer::expr::<impl hir_ty::infer::InferenceContext>::infer_block
  70: hir_ty::infer::expr::<impl hir_ty::infer::InferenceContext>::infer_expr_inner
  71: hir_ty::infer::expr::<impl hir_ty::infer::InferenceContext>::infer_expr
  72: hir_ty::infer::expr::<impl hir_ty::infer::InferenceContext>::infer_block
  73: hir_ty::infer::expr::<impl hir_ty::infer::InferenceContext>::infer_expr_inner
  74: hir_ty::infer::expr::<impl hir_ty::infer::InferenceContext>::infer_expr_coerce
  75: hir_ty::infer::infer_query
  76: salsa::runtime::Runtime::execute_query_implementation
  77: salsa::derived::slot::Slot<Q,MP>::read_upgrade
  78: salsa::derived::slot::Slot<Q,MP>::read
  79: <salsa::derived::DerivedStorage<Q,MP> as salsa::plumbing::QueryStorageOps<Q>>::try_fetch
  80: <DB as hir_ty::db::HirDatabase>::infer_query::__shim
  81: hir_ty::db::infer_wait
  82: hir::source_analyzer::SourceAnalyzer::new_for_body
  83: hir::semantics::SemanticsImpl::analyze_impl
  84: hir::semantics::SemanticsImpl::scope
  85: ide::inlay_hints::inlay_hints
  86: std::panicking::try
  87: ide::Analysis::inlay_hints
  88: rust_analyzer::handlers::handle_inlay_hints
  89: <F as threadpool::FnBox>::call_box
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
```**To Reproduce**
Steps to reproduce the behavior:
1. switch to `nixos-unstable` channel
2. install `rust-analyzer`
3. Either run `rust-analyzer analysis-stats .` in a rust project, or use the `rust-analyzer` vscode extension and watch the output

**Expected behavior**
It shouldn't produce the error, and work as intended.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
I asked in the `rust-analyzer` zulip, and they said that it's a bug that has been fixed in newer versions.

**Notify maintainers**

@oxalica

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.16, NixOS, 21.05pre287333.63586475587 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(habri): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: rust-analyzer
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122386
