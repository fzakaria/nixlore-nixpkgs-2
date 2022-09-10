From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-rust-crate: ensure info about build.rs failures reaches the log
Date: Sat, 10 Sep 2022 00:53:19 +0000
Message-ID: <190592.patch.b89077c315e5@nixpkgs.nixlore.dev>
In-Reply-To: <190592@nixpkgs.nixlore.dev>
References: <190592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190592/commits/b89077c315e55f78189dd0de28b8d117148cc533
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When execution of a `build.rs` script fails, information about the failure is
sent to stdout (using "cargo:foo=" prefixes) rather than stderr.  Because of
this, information needed to diagnose the failure is not available in `nix log`.
An example of that information is found below.

Let's do the simplest thing possible, and replace `>` with `tee` so the output
of executing `build.rs` gets copied to the log.

  cargo:warning=Could not run `"pkg-config" "--libs" "--cflags" "cairo" "cairo >= 1.14"`
  The pkg-config command could not be found.

  Most likely, you need to install a pkg-config package for your OS.
  Try `apt install pkg-config`, or `yum install pkg-config`,
  or `pkg install pkg-config` depending on your distribution.

  If you've already installed it, ensure the pkg-config command is one of the
  directories in the PATH environment variable.

  If you did not expect this build to link to a pre-installed system library,
  then check documentation of the cairo-sys-rs crate for an option to
  build the library from source, or disable features or dependencies
  that require pkg-config.
---
 pkgs/build-support/rust/build-rust-crate/configure-crate.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
index 5129777c9d51..d90723c56d07 100644
--- a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
@@ -180,7 +180,10 @@ in ''
          export CARGO_FEATURE_$feature=1
        done
 
-       target/build/${crateName}/build_script_build > target/build/${crateName}.opt
+       # build script failures are reported to stdout rather than stderr, so we
+       # use tee here instead of > to ensure that `nix log` contains useful
+       # information when a failure occurs
+       target/build/${crateName}/build_script_build | tee target/build/${crateName}.opt
      )
 
      set +e
