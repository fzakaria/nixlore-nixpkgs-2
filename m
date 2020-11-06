From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust-analyzer build fails on latest master
Date: Fri, 06 Nov 2020 11:22:48 +0000
Message-ID: <103009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103009
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
running 31 tests
test cargo_target_spec::tests::test_cfg_expr_minimal_features_needed ... ok
test diagnostics::to_proto::tests::rustc_wrong_number_of_parameters ... ok
test markdown::tests::test_format_docs_handles_plain_text ... ok
test markdown::tests::test_format_docs_keeps_comments_outside_of_rust_block ... ok
test markdown::tests::test_format_docs_skips_comments_in_rust_block ... ok
test semantic_tokens::tests::test_diff_remove_from_end ... ok
test semantic_tokens::tests::test_diff_remove_from_middle ... ok
test to_proto::tests::conv_fold_line_folding_only_fixup ... ok
test diagnostics::to_proto::tests::macro_compiler_error ... ok
test markdown::tests::test_format_docs_handles_complex_code_block_attrs ... ok
test markdown::tests::test_code_blocks_in_comments_marked_as_rust ... ok
test markdown::tests::test_format_docs_preserves_newlines ... ok
test markdown::tests::test_code_blocks_in_comments_marked_as_text ... ok
test markdown::tests::test_format_docs_handles_rust_alias ... ok
test markdown::tests::test_format_docs_handles_non_rust ... ok
test lsp_utils::tests::test_apply_document_changes ... ok
test semantic_tokens::tests::test_diff_insert_at_end ... ok
test diagnostics::to_proto::tests::rustc_mismatched_type ... ok
test semantic_tokens::tests::test_diff_insert_in_middle ... ok
test diagnostics::to_proto::tests::rustc_incompatible_type_for_trait ... ok
test diagnostics::to_proto::tests::handles_macro_location ... ok
test diagnostics::to_proto::tests::rustc_unused_variable_as_info ... ok
test diagnostics::to_proto::tests::snap_multi_line_fix ... ok
test semantic_tokens::tests::test_diff_insert_at_beginning ... ok
test markdown::tests::test_format_docs_adds_rust ... ok
test markdown::tests::test_format_docs_does_not_skip_lines_if_plain_text ... ok
test semantic_tokens::tests::test_diff_remove_from_beginning ... ok
test diagnostics::to_proto::tests::rustc_unused_variable ... ok
test diagnostics::to_proto::tests::rustc_unused_variable_as_hint ... ok
test diagnostics::to_proto::tests::clippy_pass_by_ref ... ok
test cli::load_cargo::tests::test_loading_rust_analyzer ... FAILED

failures:

---- cli::load_cargo::tests::test_loading_rust_analyzer stdout ----
thread 'cli::load_cargo::tests::test_loading_rust_analyzer' panicked at 'called `Result::unwrap()` on an `Err` value: Failed to find sysroot for Cargo.toml file /build/source/Cargo.toml. Is rust-src installed?

Caused by:
    could not find libcore in sysroot path `/nix/store/ffrvkirp3dxna998jm5j0wadjgyqf1pg-rust-src` (`RUST_SRC_PATH` might be incorrect, try unsetting it)', crates/rust-analyzer/src/cli/load_cargo.rs:109:59
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    cli::load_cargo::tests::test_loading_rust_analyzer

test result: FAILED. 30 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--lib'
builder for '/nix/store/kfdqljg7xf42372f82vz8dbvx84mwgfv-rust-analyzer-unwrapped-unstable-2020-10-19.drv' failed with exit code 101
cannot build derivation '/nix/store/kifik42ihmi8yf8yclymrx3xslrf50d1-rust-analyzer-unstable-2020-10-19.drv': 1 dependencies couldn't be built
```

cc @oxalica

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103009
