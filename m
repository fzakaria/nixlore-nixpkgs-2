From: "rpearce" <rpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.cargo-watch fails to compile on macOS Catalina
Date: Mon, 26 Apr 2021 02:30:03 +0000
Message-ID: <120688.c826459653@nixpkgs.nixlore.dev>
In-Reply-To: <120688@nixpkgs.nixlore.dev>
References: <120688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120688#issuecomment-826459653
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking after #117559 and #36140, I tried the following diff to my local `nixpkgs`
```diff
diff --git a/pkgs/development/tools/rust/cargo-watch/default.nix b/pkgs/development/tools/rust/cargo-watch/default.nix
index 43f13b2e995..9831dc48b09 100644
--- a/pkgs/development/tools/rust/cargo-watch/default.nix
+++ b/pkgs/development/tools/rust/cargo-watch/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, rustPlatform, fetchFromGitHub, CoreServices, rust }:
+{ stdenv, lib, rustPlatform, fetchFromGitHub, CoreServices, rust, libiconv }:
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-watch";
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-ku+tI0DIofV0EZ413sPjbJDUSqwTxiT8NWBeURrJW1k=";
 
-  buildInputs = lib.optional stdenv.isDarwin CoreServices;
+  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices libiconv ];
 
   # `test with_cargo` tries to call cargo-watch as a cargo subcommand
   # (calling cargo-watch with command `cargo watch`)
```
but I then got this error
```
error: builder for '/nix/store/vhpbjh0lmf24a2jbrcbx68d2gvrsya38-cargo-watch-7.6.1.drv' failed with exit code 101;
       last 10 log lines:
       >
       > failures:
       >     with_announce
       >     with_error
       >     with_poll
       >     without_announce
       >
       > test result: FAILED(B. 0 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 30.11s
       >
       > error: test failed, to rerun pass '--test echo'
       For full logs, run 'nix log /nix/store/vhpbjh0lmf24a2jbrcbx68d2gvrsya38-cargo-watch-7.6.1.drv'.
error: 1 dependencies of derivation '/nix/store/prsk6gf5g896qzah7zi6bh78bf0092fv-nix-shell-env.drv' failed to build
```
Here is the relevant full error log
```
running 4 tests
test with_poll ... FAILED
test without_announce ... FAILED
test with_announce ... FAILED
test with_error ... FAILED

failures:

---- with_poll stdout ----
thread 'with_poll' panicked at 'Unexpected failure.
code=<interrupted>
stderr=```"WARN - Polling for changes every 500 ms\n"```
code=<interrupted>
stdout=```""```
stderr=```"WARN - Polling for changes every 500 ms\n"```
', /private/tmp/nix-build-cargo-watch-7.6.1.drv-1/cargo-watch-7.6.1-vendor.tar.gz/assert_cmd/src/assert.rs:149:17
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- without_announce stdout ----
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ Snapshot Differences ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Snapshot file: tests/snapshots/echo__without_announce.stdout.snap
Snapshot: without_announce.stdout
Source: tests/echo.rs:167
-old snapshot
+new results
────────────────────────────────────────────────────────────────────────────────
std_to_string(&mut main.stdout)
────────────┬───────────────────────────────────────────────────────────────────
    1       │-without announce
    2       │-
────────────┴───────────────────────────────────────────────────────────────────
stored new snapshot /private/tmp/nix-build-cargo-watch-7.6.1.drv-1/source/tests/snapshots/echo__without_announce.stdout.snap.new
To update snapshots run `cargo insta review`
thread 'without_announce' panicked at 'snapshot assertion for 'without_announce.stdout' failed in line 167', /private/tmp/nix-build-cargo-watch-7.6.1.drv-1/cargo-watch-7.6.1-vend


stored new snapshot /private/tmp/nix-build-cargo-watch-7.6.1.drv-1/source/tests/snapshots/echo__without_announce.stdout.snap.new
To update snapshots run `cargo insta review`
thread 'without_announce' panicked at 'snapshot assertion for 'without_announce.stdout' failed in line 167', /private/tmp/nix-build-cargo-watch-7.6.1.drv-1/cargo-watch-7.6.1-vend

---- with_announce stdout ----
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ Snapshot Differences ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Snapshot file: tests/snapshots/echo__with_announce.stdout.snap
Snapshot: with_announce.stdout
Source: tests/echo.rs:133
-old snapshot
+new results
────────────────────────────────────────────────────────────────────────────────
std_to_string(&mut main.stdout)
────────────┬───────────────────────────────────────────────────────────────────
    1       │-[Running 'echo with announce']
    2       │-with announce
    3       │-[Finished running. Exit status: 0]
    4       │-
────────────┴───────────────────────────────────────────────────────────────────
stored new snapshot /private/tmp/nix-build-cargo-watch-7.6.1.drv-1/source/tests/snapshots/echo__with_announce.stdout.snap.new
To update snapshots run `cargo insta review`
thread 'with_announce' panicked at 'snapshot assertion for 'with_announce.stdout' failed in line 133', /private/tmp/nix-build-cargo-watch-7.6.1.drv-1/cargo-watch-7.6.1-vendor.tar

---- with_error stdout ----
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ Snapshot Differences ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Snapshot file: tests/snapshots/echo__with_error.stdout.snap
Snapshot: with_error.stdout
Source: tests/echo.rs:203
-old snapshot
+new results
────────────────────────────────────────────────────────────────────────────────
std_to_string(&mut main.stdout)
────────────┬───────────────────────────────────────────────────────────────────
    1       │-[Running 'echo with error && false']
    2       │-with error
    3       │-[Finished running. Exit status: 1]
    4       │-
────────────┴───────────────────────────────────────────────────────────────────
stored new snapshot /private/tmp/nix-build-cargo-watch-7.6.1.drv-1/source/tests/snapshots/echo__with_error.stdout.snap.new
To update snapshots run `cargo insta review`
thread 'with_error' panicked at 'snapshot assertion for 'with_error.stdout' failed in line 203', /private/tmp/nix-build-cargo-watch-7.6.1.drv-1/cargo-watch-7.6.1-vendor.tar.gz/in


failures:
    with_announce
    with_error
    with_poll
    without_announce
```
