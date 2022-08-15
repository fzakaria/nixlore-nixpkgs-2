From: "nosewings" <nosewings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cargo-generate broken on darwin
Date: Mon, 15 Aug 2022 09:00:07 +0000
Message-ID: <186766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186766
X-GitHub-Login: nosewings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix-shell -p cargo-generate`

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/d9wm131mxjhy967jjgqfj76vx7psvgbx-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/6jgia0kfk5d2vdqm7acxz22fn413y2h8-cargo-generate-0.14.0-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-cargo-generate-0.14.0.drv-0/source//Cargo.lock and /private/tmp/nix-build-cargo-generate-0.14.0.drv-0>
Finished cargoSetupPostPatchHook
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing cargoBuildHook
++ env CC_aarch64-apple-darwin=/nix/store/90madzhlr2rnzx2zihn3295ysr0jx325-clang-wrapper-11.1.0/bin/cc CXX_aarch64-apple-darwin=/nix/store/90madzhlr2rnzx2z>
   Compiling libc v0.2.126
   Compiling proc-macro2 v1.0.39
   Compiling unicode-ident v1.0.0
   Compiling syn v1.0.95
   Compiling memchr v2.5.0
   Compiling autocfg v1.1.0
   Compiling version_check v0.9.4
   Compiling cfg-if v1.0.0
   Compiling pkg-config v0.3.25
   Compiling once_cell v1.12.0
   Compiling regex-syntax v0.6.26
   Compiling serde_derive v1.0.137
   Compiling proc-macro-hack v0.5.19
   Compiling serde v1.0.137
   Compiling ucd-trie v0.1.3
   Compiling unicode-width v0.1.9
   Compiling maplit v1.0.2
   Compiling static_assertions v1.1.0
   Compiling percent-encoding v2.1.0
   Compiling lazy_static v1.4.0
   Compiling log v0.4.17
   Compiling adler v1.0.2
   Compiling tinyvec_macros v0.1.0
   Compiling unicode-xid v0.2.3
   Compiling gimli v0.26.1
   Compiling failure_derive v0.1.8
   Compiling rustc-demangle v0.1.21
   Compiling either v1.6.1
   Compiling itoa v1.0.2
   Compiling matches v0.1.9
   Compiling time-macros v0.2.4
   Compiling bitflags v1.3.2
   Compiling doc-comment v0.3.3
   Compiling anymap2 v0.13.0
   Compiling hex v0.4.3
   Compiling unicode-bidi v0.3.8
   Compiling crossbeam-utils v0.8.8
   Compiling unicode-segmentation v1.9.0
   Compiling quick-error v2.0.1
   Compiling strsim v0.8.0
   Compiling anyhow v1.0.57
   Compiling remove_dir_all v0.5.3
   Compiling ansi_term v0.12.1
   Compiling same-file v1.0.6
   Compiling fnv v1.0.7
   Compiling semver v1.0.9
   Compiling minimal-lexical v0.2.1
   Compiling vec_map v0.8.2
   Compiling fastrand v1.7.0
   Compiling zeroize v1.5.5
   Compiling number_prefix v0.4.0
   Compiling unicode-bom v1.1.4
   Compiling smallvec v1.8.0
   Compiling home v0.5.3
   Compiling heck v0.4.0
   Compiling path-dedot v3.0.17
   Compiling thread_local v1.1.4
   Compiling proc-macro-error-attr v1.0.4
   Compiling proc-macro-error v1.0.4
   Compiling ahash v0.7.6
   Compiling num-traits v0.2.15
   Compiling smartstring v1.0.1
   Compiling textwrap v0.11.0
   Compiling tinyvec v1.6.0
   Compiling pest v2.1.3
   Compiling miniz_oxide v0.5.3
   Compiling itertools v0.10.3
   Compiling form_urlencoded v1.0.1
   Compiling git-hash v0.9.4
   Compiling heck v0.3.3
   Compiling walkdir v2.3.2
   Compiling path-absolutize v3.0.13
   Compiling addr2line v0.17.0
   Compiling pest_meta v2.1.3
   Compiling unicode-normalization v0.1.19
   Compiling aho-corasick v0.7.18
   Compiling object v0.28.4
   Compiling bstr v0.2.17
   Compiling nom v7.1.1
   Compiling quote v1.0.18
   Compiling jobserver v0.1.24
   Compiling num_threads v0.1.6
   Compiling terminal_size v0.1.17
   Compiling getrandom v0.2.6
   Compiling atty v0.2.14
   Compiling dirs-sys v0.3.7
   Compiling tempfile v3.3.0
   Compiling git-features v0.20.0
   Compiling remove_dir_all v0.7.0
   Compiling regex v1.5.6
   Compiling idna v0.2.3
   Compiling proc-quote-impl v0.3.2
   Compiling cc v1.0.73
   Compiling time v0.3.9
   Compiling clap v2.34.0
   Compiling dirs v4.0.0
   Compiling url v2.2.2
   Compiling console v0.15.0
   Compiling globset v0.4.8
   Compiling sanitize-filename v0.4.0
   Compiling openssl-sys v0.9.73
   Compiling libz-sys v1.1.8
   Compiling backtrace v0.3.65
   Compiling libssh2-sys v0.2.23
   Compiling libgit2-sys v0.13.4+1.4.2
   Compiling dialoguer v0.10.1
   Compiling indicatif v0.16.2
   Compiling ignore v0.4.18
   Compiling proc-quote v0.4.0
   Compiling pest_generator v2.1.3
   Compiling synstructure v0.12.6
   Compiling pest_derive v2.1.0
   Compiling liquid-derive v0.26.0
   Compiling rhai_codegen v1.4.0
   Compiling structopt-derive v0.4.18
   Compiling thiserror-impl v1.0.31
   Compiling failure v0.1.8
   Compiling rhai v1.7.0
   Compiling pwd v1.3.1
   Compiling structopt v0.3.26
   Compiling git-config v0.2.1
   Compiling thiserror v1.0.31
   Compiling kstring v2.0.0
   Compiling toml v0.5.9
   Compiling liquid-core v0.26.0
   Compiling liquid-lib v0.26.0
   Compiling liquid v0.26.0
   Compiling git2 v0.14.4
   Compiling cargo-generate v0.14.0 (/private/tmp/nix-build-cargo-generate-0.14.0.drv-0/source)
    Finished release [optimized] target(s) in 1m 35s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 1 minutes 37 seconds
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
Executing cargoCheckHook
++ cargo test -j 8 --release --target aarch64-apple-darwin --frozen -- --test-threads=8 --skip favorites::favorites_default_to_git_if_not_defined --skip gi>
   Compiling regex-automata v0.1.10
   Compiling predicates-core v1.0.3
   Compiling cargo-husky v1.5.0
   Compiling normalize-line-endings v0.3.0
   Compiling difflib v0.4.0
   Compiling termtree v0.2.4
   Compiling indoc v1.0.6
   Compiling wait-timeout v0.2.0
   Compiling float-cmp v0.9.0
   Compiling predicates-tree v1.0.5
   Compiling bstr v0.2.17
   Compiling predicates v2.1.1
   Compiling globset v0.4.8
   Compiling git-config v0.2.1
   Compiling assert_cmd v2.0.4
   Compiling ignore v0.4.18
   Compiling cargo-generate v0.14.0 (/private/tmp/nix-build-cargo-generate-0.14.0.drv-0/source)
    Finished release [optimized] target(s) in 1m 47s
     Running unittests src/lib.rs (target/aarch64-apple-darwin/release/deps/cargo_generate-cd8e135dee96cf9a)

running 55 tests
test config::tests::config_try_from_errors_on_invalid_keys ... ok
test config::tests::config_try_from_handles_placeholders ... ok
test config::tests::test_deserializes_config ... ok
test config::tests::config_try_from_handles_empty ... ok
test filenames::tests::should_prevent_exploitation ... ok
test filenames::tests::should_do_happy_path ... ok
test filenames::tests::should_prevent_invalid_filenames ... ok
test git::identity_path::tests::should_pretty_path ... ok
test project_variables::tests::block_invalid_key_names ... ok
test config::tests::locate_configs_returns_empty_upon_failure ... ok
test git::utils::should_canonicalize ... FAILED
test project_variables::tests::boolean_cant_have_choices ... ok
test project_variables::tests::bools_cant_have_regex ... ok
test project_variables::tests::choices_array_cant_have_anything_but_strings ... ok
test git::gitconfig::test::should_resolve_instead_url ... ok
test project_variables::tests::choices_cant_be_an_empty_array ... ok
test project_variables::tests::choices_is_array_string_no_regex_is_fine ... ok
test config::tests::locate_configs_can_locate_paths_with_cargo_generate ... ok
test project_variables::tests::choices_is_not_array_string_is_error ... ok
test project_variables::tests::default_for_bool_only_accepts_bool ... ok
test project_variables::tests::choices_is_array_string_that_doesnt_match_regex_is_error ... ok
test project_variables::tests::default_for_boolean_is_fine ... ok
test project_variables::tests::choices_is_array_string_that_all_match_regex_is_good ... ok
test project_variables::tests::default_for_string_is_on_choices ... ok
test project_variables::tests::default_for_string_isnt_on_choices ... ok
test project_variables::tests::default_for_string_only_accepts_strings ... ok
test project_variables::tests::default_for_string_with_no_choices_and_matching_regex ... ok
test project_variables::tests::default_for_string_is_on_choices_and_matches_regex ... ok
test project_variables::tests::default_for_string_with_no_choices_and_no_regex ... ok
test project_variables::tests::default_for_string_with_no_choices_and_regex_doesnt_match ... ok
test project_variables::tests::empty_default_is_fine ... ok
test project_variables::tests::empty_type_is_string ... ok
test project_variables::tests::invalid_regex_is_err ... ok
test project_variables::tests::no_choices_boolean ... ok
test project_variables::tests::no_choices_for_type_string ... ok
test project_variables::tests::no_regex_is_ok ... ok
test project_variables::tests::only_tables_as_placeholder_values ... ok
test project_variables::tests::prompt_as_string_is_ok ... ok
test project_variables::tests::prompt_must_be_string ... ok
test project_variables::tests::prompt_cant_be_empty ... ok
test project_variables::tests::strings_can_have_regex ... ok
test project_variables::tests::type_must_be_string_type ... ok
test project_variables::tests::type_must_either_be_string_or_bool ... ok
test hooks::variable_mod::tests::test_rhai_set ... ok
test template_variables::test::names_may_contain_dash ... ok
test template_variables::test::names_may_contain_underscore ... ok
test template_variables::test::spaces_are_not_allowed_in_names ... ok
test template_variables::test::spaces_around_assignment_is_ok ... ok
test template_variables::test::names_must_start_with_word_char ... ok
test user_parsed_input::tests::should_appreviation_org_repo_to_github ... ok
test user_parsed_input::tests::should_support_bb_gl_gh_abbreviations ... ok
test template_variables::test::names_may_contain_digits ... ok
test tests::auto_locate_template_returns_base_when_no_cargo_generate_is_found ... ok
test tests::auto_locate_template_returns_path_when_single_cargo_generate_is_found ... ok
test tests::auto_locate_template_prompts_when_multiple_cargo_generate_is_found ... ok

failures:

---- git::utils::should_canonicalize stdout ----
thread 'git::utils::should_canonicalize' panicked at 'assertion failed: canonicalize_path(&PathBuf::from(\"../\")).unwrap().starts_with(\"/Users/\")', src/>
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    git::utils::should_canonicalize

test result: FAILED. 54 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass '--lib'
```

### Notify maintainers
@turboMaCk 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.5.0, macOS 12.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"darwin, nixpkgs"`
 - channels(ngpc): `"darwin, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186766
