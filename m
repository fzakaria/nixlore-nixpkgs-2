From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Refactor to keep default.nix as-is and make withPackages.nix have a single export
Date: Wed, 07 Jun 2023 07:20:21 +0000
Message-ID: <236407.patch.ed657bff50fe@nixpkgs.nixlore.dev>
In-Reply-To: <236407@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407/commits/ed657bff50fe1c7463bdd96e7082faec790f4494
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/evcxr/default.nix            | 95 ++++++++++---------
 pkgs/development/interpreters/evcxr/evcxr.nix | 62 ------------
 .../interpreters/evcxr/withPackages.nix       | 47 +++++++--
 3 files changed, 87 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/development/interpreters/evcxr/evcxr.nix

diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
index c400602da487..68d0a968d664 100644
--- a/pkgs/development/interpreters/evcxr/default.nix
+++ b/pkgs/development/interpreters/evcxr/default.nix
@@ -1,66 +1,67 @@
 { callPackage
+, fetchFromGitHub
 , lib
 , makeWrapper
-, runCommand
-
-, CoreServices
-, Security
+, pkg-config
+, stdenv
 
 , cargo
 , rustPlatform
-, rustc
+
+, gcc
+, cmake
+, libiconv
+
+, CoreServices
+, Security
 }:
 
-let
-  evcxr = callPackage ./evcxr.nix {
-    inherit CoreServices Security;
-  };
+rustPlatform.buildRustPackage rec {
+  pname = "evcxr";
+  version = "0.15.0";
 
-  withPackages = callPackage ./withPackages.nix {
-    inherit cargo rustPlatform;
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "evcxr";
+    rev = "v${version}";
+    hash = "sha256-s8zM1vxEeJYcRek1rqUmrBfvB2zCAF3iLG8UVA7WABI=";
   };
 
-  cargoHome = packageNames: runCommand "cargo-home" {} ''
-    mkdir -p $out
-    cp "${withPackages.cargoNix packageNames}"/Cargo.toml $out
-    cp "${withPackages.cargoNix packageNames}"/Cargo.lock $out
+  cargoHash = "sha256-wMo5Fq6aMiE6kg8mZoz1T3KPwKSdJcej83MB+/GRM5w=";
 
-    mkdir -p $out/src
-    touch $out/src/lib.rs
+  RUST_SRC_PATH = "${rustPlatform.rustLibSrc}";
 
-    cat <<EOT >> $out/config.toml
-    [source.crates-io]
-    replace-with = "vendored-sources"
+  nativeBuildInputs = [ pkg-config makeWrapper cmake ];
+  buildInputs = lib.optionals stdenv.isDarwin
+    [ libiconv CoreServices Security ];
 
-    [source.vendored-sources]
-    directory = "${withPackages.vendorDependencies packageNames}"
+  checkFlags = [
+    # test broken with rust 1.69:
+    # * https://github.com/evcxr/evcxr/issues/294
+    # * https://github.com/NixOS/nixpkgs/issues/229524
+    "--skip=check_for_errors"
+  ];
 
-    [net]
-    offline = true
-    EOT
+  postInstall = let
+    wrap = exe: ''
+      wrapProgram $out/bin/${exe} \
+        --prefix PATH : ${lib.makeBinPath [ cargo gcc ]} \
+        --set-default RUST_SRC_PATH "$RUST_SRC_PATH"
+    '';
+  in ''
+    ${wrap "evcxr"}
+    ${wrap "evcxr_jupyter"}
+    rm $out/bin/testing_runtime
   '';
 
-in
-
-evcxr.overrideAttrs (oldAttrs: {
-  passthru = (oldAttrs.passthru or {}) // {
-    withPackages = packageNames:
-      runCommand "evcxr" {
-        buildInputs = [makeWrapper];
-
-        makeWrapperArgs = [
-          "--set" "EVCXR_CONFIG_DIR" "${withPackages.evcxrConfigDir packageNames}"
-          "--set" "CARGO_HOME" "${cargoHome packageNames}"
-          "--prefix" "PATH" ":" "${lib.makeBinPath [rustc cargo]}"
-        ];
+  passthru = {
+    withPackages = callPackage ./withPackages.nix {};
+  };
 
-        passthru = {
-          cargoHome = cargoHome packageNames;
-        };
-      } ''
-        mkdir -p $out/bin
-        makeWrapper ${evcxr}/bin/evcxr $out/bin/evcxr $makeWrapperArgs
-        makeWrapper ${evcxr}/bin/evcxr_jupyter $out/bin/evcxr_jupyter $makeWrapperArgs
-      '';
+  meta = with lib; {
+    description = "An evaluation context for Rust";
+    homepage = "https://github.com/google/evcxr";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ protoben ma27 ];
   };
-})
+}
diff --git a/pkgs/development/interpreters/evcxr/evcxr.nix b/pkgs/development/interpreters/evcxr/evcxr.nix
deleted file mode 100644
index e075fc033c6f..000000000000
--- a/pkgs/development/interpreters/evcxr/evcxr.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ callPackage
-, fetchFromGitHub
-, pkg-config
-, lib
-, makeWrapper
-, stdenv
-
-, gcc
-, cmake
-, libiconv
-, CoreServices
-, Security
-
-, cargo
-, rustPlatform
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "evcxr";
-  version = "0.15.0";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "evcxr";
-    rev = "v${version}";
-    hash = "sha256-s8zM1vxEeJYcRek1rqUmrBfvB2zCAF3iLG8UVA7WABI=";
-  };
-
-  cargoHash = "sha256-wMo5Fq6aMiE6kg8mZoz1T3KPwKSdJcej83MB+/GRM5w=";
-
-  RUST_SRC_PATH = "${rustPlatform.rustLibSrc}";
-
-  nativeBuildInputs = [ pkg-config makeWrapper cmake ];
-  buildInputs = lib.optionals stdenv.isDarwin
-    [ libiconv CoreServices Security ];
-
-  checkFlags = [
-    # test broken with rust 1.69:
-    # * https://github.com/evcxr/evcxr/issues/294
-    # * https://github.com/NixOS/nixpkgs/issues/229524
-    "--skip=check_for_errors"
-  ];
-
-  postInstall = let
-    wrap = exe: ''
-      wrapProgram $out/bin/${exe} \
-        --prefix PATH : ${lib.makeBinPath [ cargo gcc ]} \
-        --set-default RUST_SRC_PATH "$RUST_SRC_PATH"
-    '';
-  in ''
-    ${wrap "evcxr"}
-    ${wrap "evcxr_jupyter"}
-    rm $out/bin/testing_runtime
-  '';
-
-  meta = with lib; {
-    description = "An evaluation context for Rust";
-    homepage = "https://github.com/google/evcxr";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ protoben ma27 ];
-  };
-}
diff --git a/pkgs/development/interpreters/evcxr/withPackages.nix b/pkgs/development/interpreters/evcxr/withPackages.nix
index 8f56a368f656..e446d90e0e1f 100644
--- a/pkgs/development/interpreters/evcxr/withPackages.nix
+++ b/pkgs/development/interpreters/evcxr/withPackages.nix
@@ -1,13 +1,16 @@
 { callPackage
 , fetchFromGitHub
 , lib
+, makeWrapper
 , runCommand
 , writeTextFile
 
 , python3
 
 , cargo
+, evcxr
 , rustPlatform
+, rustc
 }:
 
 let
@@ -89,16 +92,44 @@ let
 
 in
 
-{
-  inherit cratesIndex;
+packageNames:
 
-  inherit allPackageNames;
+let
+  cargoHome = runCommand "cargo-home" {} ''
+    mkdir -p $out
+    cp "${cargoNix packageNames}"/Cargo.toml $out
+    cp "${cargoNix packageNames}"/Cargo.lock $out
+
+    mkdir -p $out/src
+    touch $out/src/lib.rs
+
+    cat <<EOT >> $out/config.toml
+    [source.crates-io]
+    replace-with = "vendored-sources"
 
-  inherit cargoToml;
+    [source.vendored-sources]
+    directory = "${vendorDependencies packageNames}"
 
-  inherit cargoNix;
+    [net]
+    offline = true
+    EOT
+  '';
+in
 
-  inherit vendorDependencies;
+runCommand "evcxr" {
+  buildInputs = [makeWrapper];
 
-  inherit evcxrConfigDir;
-}
+  makeWrapperArgs = [
+    "--set" "EVCXR_CONFIG_DIR" "${evcxrConfigDir packageNames}"
+    "--set" "CARGO_HOME" "${cargoHome}"
+    "--prefix" "PATH" ":" "${lib.makeBinPath [rustc cargo]}"
+  ];
+
+  passthru = {
+    inherit cargoHome;
+  };
+} ''
+  mkdir -p $out/bin
+  makeWrapper ${evcxr}/bin/evcxr $out/bin/evcxr $makeWrapperArgs
+  makeWrapper ${evcxr}/bin/evcxr_jupyter $out/bin/evcxr_jupyter $makeWrapperArgs
+''
