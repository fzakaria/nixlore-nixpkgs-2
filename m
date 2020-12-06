From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lighthouse-ethereum: init at 1.4.0
Date: Sun, 06 Dec 2020 13:32:02 +0000
Message-ID: <106063.patch.9fda45589735@nixpkgs.nixlore.dev>
In-Reply-To: <106063@nixpkgs.nixlore.dev>
References: <106063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106063/commits/9fda45589735dba8fa4fdccf46ddcc76ba971ed5
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...se-same-version-of-discv5-everywhere.patch | 96 +++++++++++++++++++
 ...re-tests-that-require-network-access.patch | 24 +++++
 .../blockchains/lighthouse/default.nix        | 76 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 198 insertions(+)
 create mode 100644 pkgs/applications/blockchains/lighthouse/0001-Use-same-version-of-discv5-everywhere.patch
 create mode 100644 pkgs/applications/blockchains/lighthouse/0004-Ignore-tests-that-require-network-access.patch
 create mode 100644 pkgs/applications/blockchains/lighthouse/default.nix

diff --git a/pkgs/applications/blockchains/lighthouse/0001-Use-same-version-of-discv5-everywhere.patch b/pkgs/applications/blockchains/lighthouse/0001-Use-same-version-of-discv5-everywhere.patch
new file mode 100644
index 000000000000..d9ed0ce12682
--- /dev/null
+++ b/pkgs/applications/blockchains/lighthouse/0001-Use-same-version-of-discv5-everywhere.patch
@@ -0,0 +1,96 @@
+From 19b48346efa96952e38bc69b12c48f7faf88c68e Mon Sep 17 00:00:00 2001
+From: Pascal Bach <pascal.bach@nextrem.ch>
+Date: Sat, 5 Jun 2021 17:08:14 +0200
+Subject: [PATCH] Use only a single version do discv5
+
+---
+ Cargo.lock                     | 38 +++-------------------------------
+ beacon_node/network/Cargo.toml |  2 +-
+ 2 files changed, 4 insertions(+), 36 deletions(-)
+
+diff --git a/Cargo.lock b/Cargo.lock
+index 9f992430..10073977 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -1639,38 +1639,6 @@ version = "1.0.4"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "212d0f5754cb6769937f4501cc0e67f4f4483c8d2c3e1e922ee9edbe4ab4c7c0"
+ 
+-[[package]]
+-name = "discv5"
+-version = "0.1.0-beta.3"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "f6f52d2228d51e8f868a37d5b5b25b82c13552b635d5b47c3a5d53855a6fc4f0"
+-dependencies = [
+- "aes-ctr",
+- "aes-gcm 0.8.0",
+- "arrayvec",
+- "digest 0.9.0",
+- "enr",
+- "fnv",
+- "futures 0.3.14",
+- "hex",
+- "hkdf",
+- "k256",
+- "lazy_static",
+- "lru_time_cache",
+- "parking_lot",
+- "rand 0.7.3",
+- "rlp 0.5.0",
+- "sha2 0.9.3",
+- "smallvec",
+- "tokio 1.5.0",
+- "tokio-stream",
+- "tokio-util 0.6.6",
+- "tracing",
+- "tracing-subscriber",
+- "uint",
+- "zeroize",
+-]
+-
+ [[package]]
+ name = "discv5"
+ version = "0.1.0-beta.3"
+@@ -2033,7 +2001,7 @@ dependencies = [
+  "base64 0.13.0",
+  "directory",
+  "dirs 3.0.2",
+- "discv5 0.1.0-beta.3 (git+https://github.com/sigp/discv5?rev=02d2c896c66f8dc2b848c3996fedcd98e1dfec69)",
++ "discv5",
+  "error-chain",
+  "eth2_ssz",
+  "eth2_ssz_derive",
+@@ -2856,7 +2824,7 @@ version = "0.1.0"
+ dependencies = [
+  "beacon_chain",
+  "bs58 0.4.0",
+- "discv5 0.1.0-beta.3 (git+https://github.com/sigp/discv5?rev=02d2c896c66f8dc2b848c3996fedcd98e1dfec69)",
++ "discv5",
+  "environment",
+  "eth1",
+  "eth2",
+@@ -4170,7 +4138,7 @@ name = "network"
+ version = "0.2.0"
+ dependencies = [
+  "beacon_chain",
+- "discv5 0.1.0-beta.3 (registry+https://github.com/rust-lang/crates.io-index)",
++ "discv5",
+  "environment",
+  "error-chain",
+  "eth2_libp2p",
+diff --git a/beacon_node/network/Cargo.toml b/beacon_node/network/Cargo.toml
+index 0f0fad35..4d802424 100644
+--- a/beacon_node/network/Cargo.toml
++++ b/beacon_node/network/Cargo.toml
+@@ -15,7 +15,7 @@ slog-term = "2.6.0"
+ slog-async = "2.5.0"
+ logging = { path = "../../common/logging" }
+ environment = { path = "../../lighthouse/environment" }
+-discv5 = { version = "0.1.0-beta.3" }
++discv5 = { git = "https://github.com/sigp/discv5 ", rev = "02d2c896c66f8dc2b848c3996fedcd98e1dfec69", features = ["libp2p"] }
+ 
+ [dependencies]
+ beacon_chain =  { path = "../beacon_chain" }
+-- 
+2.31.1
+
diff --git a/pkgs/applications/blockchains/lighthouse/0004-Ignore-tests-that-require-network-access.patch b/pkgs/applications/blockchains/lighthouse/0004-Ignore-tests-that-require-network-access.patch
new file mode 100644
index 000000000000..6f788b6146da
--- /dev/null
+++ b/pkgs/applications/blockchains/lighthouse/0004-Ignore-tests-that-require-network-access.patch
@@ -0,0 +1,24 @@
+From 12fd701a9c92bff1c3b030b9dd70d29d01a0d8b6 Mon Sep 17 00:00:00 2001
+From: Pascal Bach <pascal.bach@nextrem.ch>
+Date: Thu, 18 Feb 2021 14:30:35 +0100
+Subject: [PATCH 4/4] Ignore tests that require network access
+
+---
+ validator_client/slashing_protection/tests/interop.rs | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/validator_client/slashing_protection/tests/interop.rs b/validator_client/slashing_protection/tests/interop.rs
+index 62cd03e2..fd426e24 100644
+--- a/validator_client/slashing_protection/tests/interop.rs
++++ b/validator_client/slashing_protection/tests/interop.rs
+@@ -21,6 +21,7 @@ fn test_root_dir() -> PathBuf {
+ }
+ 
+ #[test]
++#[ignore]
+ fn generated() {
+     for entry in test_root_dir()
+         .join("generated")
+-- 
+2.30.1
+
diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
new file mode 100644
index 000000000000..2190cb3e9e59
--- /dev/null
+++ b/pkgs/applications/blockchains/lighthouse/default.nix
@@ -0,0 +1,76 @@
+{ lib, stdenv
+, fetchFromGitHub, fetchgit
+, rustPlatform
+, pkg-config, cmake, protobuf
+, zlib, bzip2, openssl, leveldb
+, nodePackages, curl, gnumake, git
+, portable ? true
+}:
+
+let
+  # Contains the data required by the deposit_contract
+  # See `common/deposit_contract/build.rs` in the lighthous source for exact version
+  eth2specs = fetchFromGitHub {
+    owner = "ethereum";
+    repo = "eth2.0-specs";
+    rev = "v0.12.1";
+    sha256 = "05irxnskcsdbp844hgk2hwkjmgfjxin99jr1fl5b5wg1v7v7gl4y";
+  };
+  eth2specs_unsafe = fetchFromGitHub {
+    owner = "sigp";
+    repo = "unsafe-eth2-deposit-contract";
+    # NOTE: the version of the unsafe contract lags the main tag, but the v0.9.2.1 code is compatible
+    # with the unmodified v0.12.1 contract. See `common/deposit_contract/build.rs` for details.
+    rev = "v0.9.2.1";
+    sha256 = "151ahdj5114xb5hbhzsx5rx4yyry832hhm0bkx36s2np3r8v883q";
+  };
+in
+rustPlatform.buildRustPackage rec {
+  pname = "lighthouse";
+  version = "1.4.0";
+
+  src = fetchgit {
+    url = "https://github.com/sigp/lighthouse.git";
+    rev = "v${version}";
+    sha256 = "05bp3qx79gkgrbl1mdz8khi16252xkzksll980f3bff2aka8sw04";
+    # Version detection requires git to be present
+    leaveDotGit = true;
+  };
+
+  # LevelDB can't be unvendored and it requires cmake to be built
+  nativeBuildInputs = [ pkg-config cmake protobuf git ];
+  buildInputs = [ openssl zlib bzip2 leveldb ];
+  checkInputs = [ nodePackages.ganache-cli curl gnumake ];
+
+  preConfigure = ''
+    # Needed to get openssl-sys to use pkg-config.
+    export OPENSSL_NO_VENDOR=1
+
+    # Prost build needs this
+    export PROTOC="${protobuf}/bin/protoc"
+    export PROTOC_INCLUDE="${protobuf}/include"
+
+    # Use the pre fetched files instead of downloading them during build
+    export LIGHTHOUSE_DEPOSIT_CONTRACT_SPEC_URL="file://${eth2specs}/deposit_contract/contracts/validator_registration.json"
+    export LIGHTHOUSE_DEPOSIT_CONTRACT_TESTNET_URL="file://${eth2specs_unsafe}/unsafe_validator_registration.json"
+  '';
+
+  cargoBuildFlags = [ "--features" "${lib.optionalString portable "portable,"}" ];
+
+  cargoSha256 = "00ck7if514mczkg2lfy3p60sf8g0l0yq007imjiy965sby414nhg";
+  cargoPatches = [
+    ./0001-Use-same-version-of-discv5-everywhere.patch
+  ];
+
+  patches = [
+    ./0004-Ignore-tests-that-require-network-access.patch
+  ];
+
+  meta = with lib; {
+    description = "An open-source Ethereum 2.0 client, written in Rust.";
+    homepage = "https://github.com/sigp/lighthouse";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ bachp ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 285f9ec31b0c..a7619b7e9666 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28325,6 +28325,8 @@ in
 
   ledger-live-desktop = callPackage ../applications/blockchains/ledger-live-desktop { };
 
+  lighthouse-ethereum = callPackage ../applications/blockchains/lighthouse { };
+
   lightning-loop = callPackage ../applications/blockchains/lightning-loop { };
 
   lightning-pool = callPackage ../applications/blockchains/lightning-pool { };
