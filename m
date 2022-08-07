From: "Philip White" <philip@mailworks.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lighthouse: init at 2.5.1
Date: Sun, 07 Aug 2022 02:50:27 +0000
Message-ID: <185501.patch.97527632597f@nixpkgs.nixlore.dev>
In-Reply-To: <185501@nixpkgs.nixlore.dev>
References: <185501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185501/commits/97527632597f2ec5126f0ec13257d4e3ef9bc7b0
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  8 ++
 .../blockchains/lighthouse/default.nix        | 75 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 -
 pkgs/top-level/all-packages.nix               |  4 +-
 4 files changed, 84 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/applications/blockchains/lighthouse/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c89e14724550..ab27bef8bea9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10280,6 +10280,14 @@
     githubId = 178496;
     name = "Philipp Middendorf";
   };
+  pmw = {
+    email = "philip@mailworks.org";
+    matrix = "@philip4g:matrix.org";
+    name = "Philip White";
+    keys = [{
+      fingerprint = "9AB0 6C94 C3D1 F9D0 B9D9  A832 BC54 6FB3 B16C 8B0B";
+    }];
+  };
   pmy = {
     email = "pmy@xqzp.net";
     github = "pmeiyu";
diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
new file mode 100644
index 000000000000..808532bec82e
--- /dev/null
+++ b/pkgs/applications/blockchains/lighthouse/default.nix
@@ -0,0 +1,75 @@
+{ fetchFromGitHub, fetchurl, lib, rustPlatform, stdenv,
+  clang, cmake, darwin, llvmPackages, perl, protobuf }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lighthouse";
+  version = "v2.5.1";
+
+  src = fetchFromGitHub {
+    owner = "sigp";
+    repo = pname;
+    rev = version;
+    hash = "sha256-o8fntnEDRRtxDHsqHTJ3GoHpFtRpuwPQQJ+kxHV1NKA=";
+  };
+
+  cargoHash = "sha256-C/qDrlUHby57uqi4xGl3nEYhvVsYRg1AP1tCeOnf47Y=";
+
+  # Do not run tests, because currently some tests require ganache (https://www.npmjs.com/package/ganache),
+  # and I haven't figured out how to import ganache into Nixpkgs.
+  doCheck = false;
+
+  cargoBuildFlags = [
+    # Make only the `lighthouse` executable. Without this, the package produces 7 executables.
+    "-p lighthouse"
+  ];
+
+  nativeBuildInputs = [
+    # https://lighthouse-book.sigmaprime.io/installation-source.html
+    clang
+    cmake
+    llvmPackages.libclang
+    perl
+    protobuf
+  ];
+
+  # https://discourse.nixos.org/t/big-sur-frameworks-issue/10810
+  # https://github.com/nix-community/nixpkgs-fmt/issues/7
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+  ];
+
+  shellHook = lib.optionalString stdenv.isDarwin ''
+    export NIX_LDFLAGS="-F${darwin.apple_sdk.frameworks.Security}/Library/Frameworks -framework Security $NIX_LDFLAGS";
+  '';
+
+  # https://github.com/NixOS/nixpkgs/issues/52447
+  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
+
+  # These two files are needed by https://github.com/sigp/lighthouse/blob/stable/common/deposit_contract/build.rs
+  safe_contracts_file = fetchurl {
+    url = "https://raw.githubusercontent.com/ethereum/eth2.0-specs/v0.12.1/deposit_contract/contracts/validator_registration.json";
+    sha256 = "sha256-ZslAe1wkmkg8Tua/AmmEfBmjqMVcGIiYHwi+WssEwa8=";
+  };
+
+  unsafe_contracts_file = fetchurl {
+    url = "https://raw.githubusercontent.com/sigp/unsafe-eth2-deposit-contract/v0.9.2.1/unsafe_validator_registration.json";
+    sha256 = "sha256-aeTeHRT3QtxBRSNMCITIWmx89vGtox2OzSff8vZ+RYY=";
+  };
+
+  LIGHTHOUSE_DEPOSIT_CONTRACT_SPEC_URL = "file://${safe_contracts_file}";
+  LIGHTHOUSE_DEPOSIT_CONTRACT_TESTNET_URL = "file://${unsafe_contracts_file}";
+  meta = with lib; {
+    description = "An open-source Ethereum consensus client, written in Rust and maintained by Sigma Prime.";
+    homepage = "https://github.com/sigp/lighthouse";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ pmw ];
+  };
+
+  # The following logic provides the Web3signer to avoid a network download in
+  # https://github.com/sigp/lighthouse/blob/stable/testing/web3signer_tests/build.rs
+  LIGHTHOUSE_WEB3SIGNER_VERSION = "22.8.0"; # `tag_name` from https://api.github.com/repos/ConsenSys/web3signer/releases/latest
+  web3signer_file = fetchurl {
+    url = "https://artifacts.consensys.net/public/web3signer/raw/names/web3signer.zip/versions/${LIGHTHOUSE_WEB3SIGNER_VERSION}/web3signer-${LIGHTHOUSE_WEB3SIGNER_VERSION}.zip";
+    sha256 = "sha256-4Fjx8iZEqAzym8EAT8L5TI7aT1I/1IhNURHiX1MADPE=";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c19acf8ce4e0..78860047f25f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -756,7 +756,6 @@ mapAliases ({
   libva1-full = throw "'libva1-full' has been renamed to/replaced by 'libva1'"; # Converted to throw 2022-02-22
   libwnck3 = libwnck;
   lightdm_gtk_greeter = lightdm-gtk-greeter; # Added 2022-08-01
-  lighthouse = throw "lighthouse has been removed: abandoned by upstream"; # Added 2022-04-24
   lighttable = throw "'lighttable' crashes (SIGSEGV) on startup, has not been updated in years and depends on deprecated GTK2"; # Added 2022-06-15
   lilypond-unstable = lilypond; # Added 2021-03-11
   lilyterm = throw "lilyterm has been removed from nixpkgs, because it was relying on a vte version that depended on python2"; # Added 2022-01-14
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 50140c0553a9..a5adaffafa80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36306,7 +36306,5 @@ with pkgs;
 
   mictray = callPackage ../tools/audio/mictray { };
 
-  swift-corelibs-libdispatch = callPackage ../development/libraries/swift-corelibs-libdispatch { };
-
-  swaysettings = callPackage ../applications/misc/swaysettings { };
+  lighthouse = callPackage ../applications/blockchains/lighthouse { };
 }
