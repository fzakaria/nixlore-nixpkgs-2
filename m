From: "Ian Macalinao" <ian@moving.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] move-cli: init at unstable-2022-08-28
Date: Sun, 28 Aug 2022 16:33:31 +0000
Message-ID: <188655.patch.e8d7645c8d96@nixpkgs.nixlore.dev>
In-Reply-To: <188655@nixpkgs.nixlore.dev>
References: <188655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188655/commits/e8d7645c8d96b93ad987e8e4494b4002efe70049
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/move/move-cli/default.nix           | 119 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +
 2 files changed, 123 insertions(+)
 create mode 100644 pkgs/development/tools/move/move-cli/default.nix

diff --git a/pkgs/development/tools/move/move-cli/default.nix b/pkgs/development/tools/move/move-cli/default.nix
new file mode 100644
index 000000000000..536cef569915
--- /dev/null
+++ b/pkgs/development/tools/move/move-cli/default.nix
@@ -0,0 +1,119 @@
+{ fetchFromGitHub
+, lib
+, rustPlatform
+, pkg-config
+, openssl
+, zlib
+, stdenv
+, git
+, IOKit
+, Security
+, CoreFoundation
+, AppKit
+, System
+  # Prover dependencies
+, z3
+, icu
+, boogie
+, dotnet-sdk
+}:
+
+let
+  common = { buildFeatures ? [ ] }:
+    let
+      # Default to not running tests.
+      # Tests do not pass with the `address20` or `address32` features enabled, since
+      # expected outputs were generated with no features. (16 byte addresses)
+      # We should run tests on `move-cli` with no features enabled.
+      doCheck = (builtins.length buildFeatures) == 0;
+      # `dotnet-sdk` only works on 64-bit systems, so we can't run
+      # the Move prover on `i686`.
+      # Exclude Move prover tests until z3 4.11 is on Nixpkgs
+      # installProver = !stdenv.isi686;
+      installProver = false;
+    in
+    rustPlatform.buildRustPackage rec {
+      inherit buildFeatures doCheck;
+
+      pname = "move";
+      version = "unstable-2022-08-28";
+      src = fetchFromGitHub {
+        owner = "move-language";
+        repo = "move";
+        rev = "bc57bf2df7aee3f639ec670af5c6ff5341d89a9d";
+        sha256 = "sha256-4BCwDTfdH8TTeF+zJyea3WsoU0YGgGSS1B3FxEZ6Ulk=";
+      };
+
+      cargoSha256 = "sha256-BTbChMtwSD5GIHLXUaEMlk3PMMh7jgR9yWk2W4J4El8=";
+      verifyCargoDeps = true;
+
+      nativeBuildInputs = [ pkg-config ];
+      buildInputs = [ openssl zlib git ] ++ (lib.optionals stdenv.isDarwin ([
+        IOKit
+        Security
+        CoreFoundation
+        AppKit
+      ] ++ (lib.optionals stdenv.isAarch64 [ System ])))
+        ++ (lib.optionals installProver [
+        z3
+        icu
+        boogie
+        dotnet-sdk
+      ]);
+
+      # Set $MOVE_HOME to $TMPDIR to prevent tests from writing to the home directory.
+      preCheck = ''
+        export MOVE_HOME=$TMPDIR
+        ${lib.optionalString installProver ''
+          export BOOGIE_EXE=${boogie}/bin/boogie
+          export Z3_EXE=${z3}/bin/z3
+          export DOTNET_ROOT=${dotnet-sdk}
+          export LD_LIBRARY_PATH=${icu}/lib
+        ''}
+      '';
+
+      # We want to check with `--profile ci`, so we use `--debug` here to get rid of the
+      # `--release` flag.
+      checkType = "debug";
+      cargoTestFlags = [
+        "--workspace"
+        "--profile"
+        "ci"
+        # Ignore Solidity tests since they require a specific version of Solc.
+        "--exclude"
+        "evm-exec-utils"
+        "--exclude"
+        "move-to-yul"
+      ] ++ (lib.optionals (!installProver) [
+        "--exclude"
+        "move-prover"
+      ]);
+      cargoCheckFlags = lib.optionals (!installProver) [
+        "--skip"
+        "prove"
+      ];
+
+      meta = with lib; {
+        description = "CLI frontend for the Move compiler and VM";
+        longDescription = ''
+          Move is a programming language for writing safe smart contracts originally
+          developed at Facebook to power the Diem blockchain. Move is designed to be
+          a platform-agnostic language to enable common libraries, tooling, and
+          developer communities across diverse blockchains with vastly different
+          data and execution models.
+        '';
+        homepage = "https://github.com/move-language/move";
+        license = licenses.asl20;
+        maintainers = with maintainers; [ macalinao ];
+      };
+    };
+in
+rec {
+  move-cli = common { };
+  move-cli-address20 = common {
+    buildFeatures = [ "address20" ];
+  };
+  move-cli-address32 = common {
+    buildFeatures = [ "address32" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c85ae5413403..d9e348697aa2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24550,6 +24550,10 @@ with pkgs;
 
   moq = callPackage ../development/tools/moq { };
 
+  inherit (callPackages ../development/tools/move/move-cli {
+    inherit (darwin.apple_sdk.frameworks) IOKit Security CoreFoundation AppKit System;
+  }) move-cli move-cli-address20 move-cli-address32;
+
   quicktemplate = callPackage ../development/tools/quicktemplate { };
 
   linux_logo = callPackage ../tools/misc/linux-logo { };
