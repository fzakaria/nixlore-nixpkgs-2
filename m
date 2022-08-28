From: "Ian Macalinao" <ian@moving.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Add wrapper for Move prover runtime dependencies
Date: Sun, 28 Aug 2022 16:33:33 +0000
Message-ID: <188655.patch.3a36e80ff448@nixpkgs.nixlore.dev>
In-Reply-To: <188655@nixpkgs.nixlore.dev>
References: <188655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188655/commits/3a36e80ff4485964d3de915f192ad3b222ea06ae
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/move/move-cli/default.nix           | 150 +++++++++---------
 .../tools/move/wrapWithMoveProverDeps.nix     |  43 +++++
 pkgs/top-level/all-packages.nix               |   1 +
 3 files changed, 123 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/development/tools/move/wrapWithMoveProverDeps.nix

diff --git a/pkgs/development/tools/move/move-cli/default.nix b/pkgs/development/tools/move/move-cli/default.nix
index 5bdcea64ae6e..dacaac01a07a 100644
--- a/pkgs/development/tools/move/move-cli/default.nix
+++ b/pkgs/development/tools/move/move-cli/default.nix
@@ -16,10 +16,18 @@
 , icu
 , boogie
 , dotnet-sdk
+, callPackage
+, wrapWithMoveProverDeps
 }:
 
 let
+  # Tests only pass on Z3 4.11.
   z3 = z3_4_11;
+  # `dotnet-sdk` only works on 64-bit systems, so we can't run
+  # the Move prover on `i686`.
+  # Exclude Move prover tests until z3 4.11 is on Nixpkgs
+  installProver = !stdenv.isi686;
+
   common = { buildFeatures ? [ ] }:
     let
       # Default to not running tests.
@@ -27,84 +35,84 @@ let
       # expected outputs were generated with no features. (16 byte addresses)
       # We should run tests on `move-cli` with no features enabled.
       doCheck = (builtins.length buildFeatures) == 0;
-      # `dotnet-sdk` only works on 64-bit systems, so we can't run
-      # the Move prover on `i686`.
-      # Exclude Move prover tests until z3 4.11 is on Nixpkgs
-      installProver = !stdenv.isi686;
-    in
-    rustPlatform.buildRustPackage rec {
-      inherit buildFeatures doCheck;
+      package = rustPlatform.buildRustPackage rec {
+        inherit buildFeatures doCheck;
 
-      pname = "move";
-      version = "unstable-2022-08-28";
-      src = fetchFromGitHub {
-        owner = "move-language";
-        repo = "move";
-        rev = "bc57bf2df7aee3f639ec670af5c6ff5341d89a9d";
-        sha256 = "sha256-4BCwDTfdH8TTeF+zJyea3WsoU0YGgGSS1B3FxEZ6Ulk=";
-      };
+        pname = "move";
+        version = "unstable-2022-08-28";
+        src = fetchFromGitHub {
+          owner = "move-language";
+          repo = "move";
+          rev = "bc57bf2df7aee3f639ec670af5c6ff5341d89a9d";
+          sha256 = "sha256-4BCwDTfdH8TTeF+zJyea3WsoU0YGgGSS1B3FxEZ6Ulk=";
+        };
 
-      cargoSha256 = "sha256-BTbChMtwSD5GIHLXUaEMlk3PMMh7jgR9yWk2W4J4El8=";
+        cargoSha256 = "sha256-BTbChMtwSD5GIHLXUaEMlk3PMMh7jgR9yWk2W4J4El8=";
 
-      nativeBuildInputs = [ pkg-config ];
-      buildInputs = [ openssl zlib git ] ++ (lib.optionals stdenv.isDarwin ([
-        IOKit
-        Security
-        CoreFoundation
-        AppKit
-      ] ++ (lib.optionals stdenv.isAarch64 [ System ])))
-        ++ (lib.optionals installProver [
-        z3
-        icu
-        boogie
-        dotnet-sdk
-      ]);
+        nativeBuildInputs = [ pkg-config ];
+        buildInputs = [ openssl zlib git ] ++ (lib.optionals stdenv.isDarwin ([
+          IOKit
+          Security
+          CoreFoundation
+          AppKit
+        ] ++ (lib.optionals stdenv.isAarch64 [ System ])))
+          ++ (lib.optionals installProver [
+          z3
+          icu
+          boogie
+          dotnet-sdk
+        ]);
 
-      # Set $MOVE_HOME to $TMPDIR to prevent tests from writing to the home directory.
-      preCheck = ''
-        export MOVE_HOME=$TMPDIR
-        ${lib.optionalString installProver ''
-          export BOOGIE_EXE=${boogie}/bin/boogie
-          export Z3_EXE=${z3}/bin/z3
-          export DOTNET_ROOT=${dotnet-sdk}
-          export LD_LIBRARY_PATH=${icu}/lib
-        ''}
-      '';
+        # Set $MOVE_HOME to $TMPDIR to prevent tests from writing to the home directory.
+        preCheck = ''
+          export MOVE_HOME=$TMPDIR
+          ${lib.optionalString installProver ''
+            export BOOGIE_EXE=${boogie}/bin/boogie
+            export Z3_EXE=${z3}/bin/z3
+            export DOTNET_ROOT=${dotnet-sdk}
+            export LD_LIBRARY_PATH=${icu}/lib
+          ''}
+        '';
 
-      # We want to check with `--profile ci`, so we use `--debug` here to get rid of the
-      # `--release` flag.
-      checkType = "debug";
-      cargoTestFlags = [
-        "--workspace"
-        "--profile"
-        "ci"
-        # Ignore Solidity tests since they require a specific version of Solc.
-        "--exclude"
-        "evm-exec-utils"
-        "--exclude"
-        "move-to-yul"
-      ] ++ (lib.optionals (!installProver) [
-        "--exclude"
-        "move-prover"
-      ]);
-      cargoCheckFlags = lib.optionals (!installProver) [
-        "--skip"
-        "prove"
-      ];
+        # We want to check with `--profile ci`, so we use `--debug` here to get rid of the
+        # `--release` flag.
+        checkType = "debug";
+        cargoTestFlags = [
+          "--workspace"
+          "--profile"
+          "ci"
+          # Ignore Solidity tests since they require a specific version of Solc.
+          "--exclude"
+          "evm-exec-utils"
+          "--exclude"
+          "move-to-yul"
+        ] ++ (lib.optionals (!installProver) [
+          "--exclude"
+          "move-prover"
+        ]);
+        cargoCheckFlags = lib.optionals (!installProver) [
+          "--skip"
+          "prove"
+        ];
 
-      meta = with lib; {
-        description = "CLI frontend for the Move compiler and VM";
-        longDescription = ''
-          Move is a programming language for writing safe smart contracts originally
-          developed at Facebook to power the Diem blockchain. Move is designed to be
-          a platform-agnostic language to enable common libraries, tooling, and
-          developer communities across diverse blockchains with vastly different
-          data and execution models.
-        '';
-        homepage = "https://github.com/move-language/move";
-        license = licenses.asl20;
-        maintainers = with maintainers; [ macalinao ];
+        meta = with lib; {
+          description = "CLI frontend for the Move compiler and VM";
+          longDescription = ''
+            Move is a programming language for writing safe smart contracts originally
+            developed at Facebook to power the Diem blockchain. Move is designed to be
+            a platform-agnostic language to enable common libraries, tooling, and
+            developer communities across diverse blockchains with vastly different
+            data and execution models.
+          '';
+          homepage = "https://github.com/move-language/move";
+          license = licenses.asl20;
+          maintainers = with maintainers; [ macalinao ];
+        };
       };
+    in
+    wrapWithMoveProverDeps {
+      inherit package;
+      bin = "move";
     };
 in
 rec {
diff --git a/pkgs/development/tools/move/wrapWithMoveProverDeps.nix b/pkgs/development/tools/move/wrapWithMoveProverDeps.nix
new file mode 100644
index 000000000000..62cf2a8a0cf4
--- /dev/null
+++ b/pkgs/development/tools/move/wrapWithMoveProverDeps.nix
@@ -0,0 +1,43 @@
+# This file returns a function for wrapping a package with the Move prover
+# dependencies injected into the environment.
+# This would generally be used by any downstream consumer of the Move CLI common repository,
+# e.g. Aptos or Sui.
+{ stdenv
+, z3_4_11
+, icu
+, boogie
+, dotnet-sdk
+, symlinkJoin
+, makeWrapper
+}:
+
+let
+  z3 = z3_4_11;
+in
+{ package
+, bin
+}:
+
+let
+  installProver = !stdenv.isi686;
+in
+if installProver then
+  symlinkJoin
+  {
+    name = "${package.name}-${bin}-with-move-prover-deps";
+    paths = [
+      package
+      z3
+      icu
+      boogie
+      dotnet-sdk
+    ];
+    buildInputs = [ makeWrapper ];
+    postBuild = ''
+      wrapProgram $out/bin/${bin} \
+        --set Z3_EXE ${z3}/bin/z3 \
+        --set DOTNET_ROOT ${dotnet-sdk} \
+        --set LD_LIBRARY_PATH ${icu}/lib \
+        --set BOOGIE_EXE ${boogie}/bin/boogie
+    '';
+  } else package
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d9e348697aa2..3a32c3852699 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24550,6 +24550,7 @@ with pkgs;
 
   moq = callPackage ../development/tools/moq { };
 
+  wrapWithMoveProverDeps = callPackage ../development/tools/move/wrapWithMoveProverDeps.nix { };
   inherit (callPackages ../development/tools/move/move-cli {
     inherit (darwin.apple_sdk.frameworks) IOKit Security CoreFoundation AppKit System;
   }) move-cli move-cli-address20 move-cli-address32;
