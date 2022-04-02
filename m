From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixup! clvm-tools-rs: init at 0.1.8
Date: Sat, 02 Apr 2022 07:40:34 +0000
Message-ID: <166908.patch.2efba406c6bc@nixpkgs.nixlore.dev>
In-Reply-To: <166908@nixpkgs.nixlore.dev>
References: <166908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166908/commits/2efba406c6bc5d3bcbcb27d50578faf9c32906be
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../clvm-tools-rs/bump-cargo-lock.patch       | 13 ++++++
 .../python-modules/clvm-tools-rs/default.nix  | 42 +++++--------------
 2 files changed, 24 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/development/python-modules/clvm-tools-rs/bump-cargo-lock.patch

diff --git a/pkgs/development/python-modules/clvm-tools-rs/bump-cargo-lock.patch b/pkgs/development/python-modules/clvm-tools-rs/bump-cargo-lock.patch
new file mode 100644
index 000000000000..957c665dbfd5
--- /dev/null
+++ b/pkgs/development/python-modules/clvm-tools-rs/bump-cargo-lock.patch
@@ -0,0 +1,13 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 2e42029..1279327 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -118,7 +118,7 @@ dependencies = [
+ 
+ [[package]]
+ name = "clvm_tools_rs"
+-version = "0.1.8"
++version = "0.1.9"
+ dependencies = [
+  "bls12_381",
+  "bytestream",
diff --git a/pkgs/development/python-modules/clvm-tools-rs/default.nix b/pkgs/development/python-modules/clvm-tools-rs/default.nix
index ede259b087e3..229c4f90382d 100644
--- a/pkgs/development/python-modules/clvm-tools-rs/default.nix
+++ b/pkgs/development/python-modules/clvm-tools-rs/default.nix
@@ -4,58 +4,38 @@
 , rustPlatform
 , pythonOlder
 , openssl
+, maturin
 , perl
-, pkgs
 }:
 
-let
-  # clvm-rs does not work with maturin 0.12
-  # https://github.com/Chia-Network/clvm_rs/commit/32fba40178a5440a1306623f47d8b0684ae2339a#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711
-  maturin_0_11 = with pkgs; rustPlatform.buildRustPackage rec {
-    pname = "maturin";
-    version = "0.11.5";
-    src = fetchFromGitHub {
-      owner = "PyO3";
-      repo = "maturin";
-      rev = "v${version}";
-      hash = "sha256-hwc6WObcJa6EXf+9PRByUtiupMMYuXThA8i/K4rl0MA=";
-    };
-    cargoHash = "sha256-qGCEfKpQwAC57LKonFnUEgLW4Cc7HFJgSyUOzHkKN9c=";
-
-
-    nativeBuildInputs = [ pkg-config ];
-
-    buildInputs = lib.optionals stdenv.isLinux [ dbus ]
-      ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security libiconv ];
-
-    # Requires network access, fails in sandbox.
-    doCheck = false;
-  };
-in
-
 buildPythonPackage rec {
   pname = "clvm_tools_rs";
-  version = "0.1.8";
+  version = "0.1.9";
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "Chia-Network";
     repo = "clvm_tools_rs";
     rev = version;
-    sha256 = "sha256-laECT+EkUMAvpVc/yuXT1wPyP9hTE492IgOZ5T1brtk=";
+    sha256 = "sha256-nEsiuTRvzXQO2W7jCf3/XuEPfVRqlPBy513xG+E+0+8=";
   };
 
+  patches = [
+    ./bump-cargo-lock.patch
+  ];
+
   cargoDeps = rustPlatform.fetchCargoTarball {
-    inherit src;
+    inherit src patches;
     name = "${pname}-${version}";
-    sha256 = "sha256-mlHi+WOmUIwAJIV4uA6+H2o1enmPWhAFVscJZaolf8Q=";
+
+    sha256 = "sha256-7wF4goWcPmfMufZi9D8tupHTHcNRAM472LIPylIB2z4=";
   };
 
   format = "pyproject";
 
   nativeBuildInputs = [
+    maturin
     perl # used by openssl-sys to configure
-    maturin_0_11
   ] ++ (with rustPlatform; [
     cargoSetupHook
     maturinBuildHook
