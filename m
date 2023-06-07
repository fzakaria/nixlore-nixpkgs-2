From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] evcxr.withPackages: init
Date: Wed, 07 Jun 2023 07:20:16 +0000
Message-ID: <236407.patch.2c703e563543@nixpkgs.nixlore.dev>
In-Reply-To: <236407@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407/commits/2c703e5635436b59318e8aab822772fe0fe9483c
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/evcxr/default.nix            |  97 +++++++++-------
 pkgs/development/interpreters/evcxr/evcxr.nix |  62 ++++++++++
 .../evcxr/python/build_init_evcxr.py          |  28 +++++
 .../interpreters/evcxr/withPackages.nix       | 109 ++++++++++++++++++
 4 files changed, 252 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/development/interpreters/evcxr/evcxr.nix
 create mode 100644 pkgs/development/interpreters/evcxr/python/build_init_evcxr.py
 create mode 100644 pkgs/development/interpreters/evcxr/withPackages.nix

diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
index 5219992e26c4..be72a0ba9b72 100644
--- a/pkgs/development/interpreters/evcxr/default.nix
+++ b/pkgs/development/interpreters/evcxr/default.nix
@@ -1,48 +1,57 @@
-{ cargo, fetchFromGitHub, makeWrapper, pkg-config, rustPlatform, lib, stdenv
-, gcc, cmake, libiconv, CoreServices, Security }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "evcxr";
-  version = "0.15.0";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "evcxr";
-    rev = "v${version}";
-    sha256 = "sha256-s8zM1vxEeJYcRek1rqUmrBfvB2zCAF3iLG8UVA7WABI=";
+{ callPackage
+, lib
+, makeWrapper
+, runCommand
+
+, CoreServices
+, Security
+
+, cargo
+, rustPlatform
+, rustc
+}:
+
+let
+  evcxr = callPackage ./evcxr.nix {
+    inherit CoreServices Security;
   };
 
-  cargoSha256 = "sha256-wMo5Fq6aMiE6kg8mZoz1T3KPwKSdJcej83MB+/GRM5w=";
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
+  withPackages = callPackage ./withPackages.nix {
+    inherit cargo rustPlatform;
+  };
+
+  cargoHome = packageNames: runCommand "cargo-home" {} ''
+    mkdir -p $out/index_base
+    ln -s ${withPackages.cratesIndex} $out/index_base/index
+
+    mkdir -p $out
+
+    cp "${withPackages.cargoNix packageNames}"/Cargo.toml $out
+    cp "${withPackages.cargoNix packageNames}"/Cargo.lock $out
+
+    cat <<EOT >> $out/config.toml
+    [source.crates-io]
+    replace-with = "vendored-sources"
+
+    [source.vendored-sources]
+    directory = "${withPackages.vendorDependencies packageNames}"
+
+    [net]
+    offline = true
+    EOT
   '';
 
-  meta = with lib; {
-    description = "An evaluation context for Rust";
-    homepage = "https://github.com/google/evcxr";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ protoben ma27 ];
-  };
-}
+in
+
+evcxr.overrideAttrs (oldAttrs: {
+  passthru = (oldAttrs.passthru or {}) // {
+    withPackages = packageNames:
+      runCommand "evcxr" { buildInputs = [makeWrapper]; } ''
+        mkdir -p $out/bin
+        makeWrapper ${evcxr}/bin/evcxr $out/bin/evcxr \
+          --set EVCXR_CONFIG_DIR ${withPackages.evcxrConfigDir packageNames} \
+          --set CARGO_HOME ${cargoHome packageNames} \
+          --prefix PATH : ${lib.makeBinPath [rustc cargo]}
+      '';
+    };
+})
diff --git a/pkgs/development/interpreters/evcxr/evcxr.nix b/pkgs/development/interpreters/evcxr/evcxr.nix
new file mode 100644
index 000000000000..8de09f1792ba
--- /dev/null
+++ b/pkgs/development/interpreters/evcxr/evcxr.nix
@@ -0,0 +1,62 @@
+{ callPackage
+, fetchFromGitHub
+, pkg-config
+, lib
+, makeWrapper
+, stdenv
+
+, gcc
+, cmake
+, libiconv
+, CoreServices
+, Security
+
+, cargo
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "evcxr";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "evcxr";
+    rev = "v${version}";
+    sha256 = "sha256-s8zM1vxEeJYcRek1rqUmrBfvB2zCAF3iLG8UVA7WABI=";
+  };
+
+  cargoSha256 = "sha256-wMo5Fq6aMiE6kg8mZoz1T3KPwKSdJcej83MB+/GRM5w=";
+
+  RUST_SRC_PATH = "${rustPlatform.rustLibSrc}";
+
+  nativeBuildInputs = [ pkg-config makeWrapper cmake ];
+  buildInputs = lib.optionals stdenv.isDarwin
+    [ libiconv CoreServices Security ];
+
+  checkFlags = [
+    # test broken with rust 1.69:
+    # * https://github.com/evcxr/evcxr/issues/294
+    # * https://github.com/NixOS/nixpkgs/issues/229524
+    "--skip=check_for_errors"
+  ];
+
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
+  '';
+
+  meta = with lib; {
+    description = "An evaluation context for Rust";
+    homepage = "https://github.com/google/evcxr";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ protoben ma27 ];
+  };
+}
diff --git a/pkgs/development/interpreters/evcxr/python/build_init_evcxr.py b/pkgs/development/interpreters/evcxr/python/build_init_evcxr.py
new file mode 100644
index 000000000000..d32778f1d6a3
--- /dev/null
+++ b/pkgs/development/interpreters/evcxr/python/build_init_evcxr.py
@@ -0,0 +1,28 @@
+#!/usr/bin/env python3
+
+import json
+from pathlib import Path
+import toml
+import sys
+
+vendor_dir = Path(sys.argv[1])
+package_names = json.loads(sys.argv[2])
+cargo_lock_path = Path(sys.argv[3])
+out = Path(sys.argv[4])
+
+
+name_to_dir = {}
+for subdir in (f for f in vendor_dir.resolve().glob('**/*') if f.is_dir()):
+  cargo_toml_path = subdir / "Cargo.toml"
+  if not cargo_toml_path.exists(): continue
+
+  cargo_toml = toml.load(cargo_toml_path)
+
+  if "package" in cargo_toml:
+    if "name" in cargo_toml["package"]:
+      name_to_dir[cargo_toml["package"]["name"]] = subdir
+
+with open(out, "a") as f:
+  for package in package_names:
+    if package in name_to_dir:
+      f.write(f""":dep {package} = {{ path = "{str(name_to_dir[package])}" }}\n""")
diff --git a/pkgs/development/interpreters/evcxr/withPackages.nix b/pkgs/development/interpreters/evcxr/withPackages.nix
new file mode 100644
index 000000000000..c0a3b0d46479
--- /dev/null
+++ b/pkgs/development/interpreters/evcxr/withPackages.nix
@@ -0,0 +1,109 @@
+{ callPackage
+, fetchFromGitHub
+, lib
+, runCommand
+
+, python3
+
+, cargo
+, rustPlatform
+}:
+
+let
+  cratesIndex = fetchFromGitHub {
+    owner = "rust-lang";
+    repo = "crates.io-index";
+    rev = "d3be09973f4126cda5f8e8e77402e93be5f11bfe";
+    sha256 = "1pnsk6a7w71mv792rgf6l5jn3di0zmdibv8h4vbh0jwjr2w37yf2";
+  };
+
+  allPackageNames = runCommand "rust-package-names.nix" {} ''
+    echo "[" >> $out
+
+    find "${cratesIndex}" -type f -exec basename {} \; \
+      | awk '{ print "\""$0"\""}' \
+      | sort \
+      >> $out
+
+    echo "]" >> $out
+  '';
+
+  cargoToml = packageNames: runCommand "Cargo.toml" { buildInputs = [cargo]; } ''
+    # Generate Cargo.toml
+    cat <<EOT >> Cargo.toml
+    [package]
+    name = "rust_environment"
+    version = "0.1.0"
+    edition = "2018"
+
+    [dependencies]
+    EOT
+
+    for name in ${toString packageNames}; do
+      echo "$name = \"*\"" >> Cargo.toml
+    done
+
+    cp Cargo.toml $out
+  '';
+
+  cargoNix = packageNames: runCommand "Cargo-nix" { buildInputs = [cargo]; } ''
+    cp "${cargoToml packageNames}" Cargo.toml
+
+    # Generate lib.rs
+    mkdir -p "src"
+    touch src/lib.rs
+
+    # Set up fake index
+    mkdir -p index_base
+    ln -s ${cratesIndex} index_base/index
+
+    # Set up HOME with cargo config
+    mkdir -p home/.cargo
+    export HOME=$(pwd)/home
+    cat <<EOT >> home/.cargo/config
+    [source.crates-io]
+    local-registry = "$(pwd)/index_base"
+    EOT
+
+    cargo generate-lockfile --offline
+
+    echo "{rustPlatform}: rustPlatform.importCargoLock { lockFile = ./Cargo.lock; }" >> default.nix
+
+    mkdir -p $out
+    cp -r Cargo.toml Cargo.lock default.nix $out
+  '';
+
+  vendorDependencies = packageNames:
+    callPackage "${cargoNix packageNames}" {
+      inherit rustPlatform;
+    };
+
+  evcxrConfigDir = packageNames:
+    let
+      deps = vendorDependencies packageNames;
+    in
+      runCommand "evcxr-config" { buildInputs = [(python3.withPackages (ps: [ps.toml]))]; } ''
+        mkdir -p $out
+        echo ":offline 1" >> $out/init.evcxr
+        python ${./python}/build_init_evcxr.py \
+          '${deps}'\
+          '${lib.generators.toJSON {} packageNames}' \
+          "${cargoNix packageNames}/Cargo.lock" \
+          "$out/init.evcxr"
+      '';
+
+in
+
+rec {
+  inherit cratesIndex;
+
+  inherit allPackageNames;
+
+  inherit cargoToml;
+
+  inherit cargoNix;
+
+  inherit vendorDependencies;
+
+  inherit evcxrConfigDir;
+}
