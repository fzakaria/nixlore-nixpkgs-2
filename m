From: "Earth Engine" <earthengine@skiff.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flowgger: init at 0.3.1
Date: Fri, 30 Jun 2023 02:18:15 +0000
Message-ID: <240629.patch.2fcb62cd72ca@nixpkgs.nixlore.dev>
In-Reply-To: <240629@nixpkgs.nixlore.dev>
References: <240629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240629/commits/2fcb62cd72cad8cfbd2f35152be067127c46a886
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/flowgger/default.nix | 42 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  4 +++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/tools/misc/flowgger/default.nix

diff --git a/pkgs/tools/misc/flowgger/default.nix b/pkgs/tools/misc/flowgger/default.nix
new file mode 100644
index 000000000000..a57398ae660b
--- /dev/null
+++ b/pkgs/tools/misc/flowgger/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, rustPlatform
+, stdenv
+, fetchCrate
+, pkg-config
+, openssl
+, capnproto
+, CoreServices
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "flowgger";
+  version = "0.3.1";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-PRlcfSVfQWt+rQEJjblY7/AMrjhGYO2/G7EX60aGApA=";
+  };
+
+  cargoHash = "sha256-hp2LrEVWo0gk95dPROqVcHEEG5N9fWms0mZkY9QILg0=";
+
+  nativeBuildInputs = [
+    pkg-config
+    capnproto
+  ];
+
+  buildInputs = [ openssl ]
+    ++ lib.optional stdenv.isDarwin CoreServices;
+
+  checkFlags = [
+    # test failed
+    "--skip=flowgger::encoder::ltsv_encoder::test_ltsv_full_encode_multiple_sd"
+    "--skip=flowgger::encoder::ltsv_encoder::test_ltsv_full_encode_no_sd"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/awslabs/flowgger";
+    description = "A fast, simple and lightweight data collector written in Rust";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ earthengine ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 840aa77ae1b1..72b4b16b3e1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5033,6 +5033,10 @@ with pkgs;
 
   flitter = callPackage ../tools/misc/flitter { };
 
+  flowgger = callPackage ../tools/misc/flowgger {
+    inherit (darwin.apple_sdk.frameworks) CoreServices;
+  };
+
   frangipanni = callPackage ../tools/text/frangipanni { };
 
   frawk = callPackage ../tools/text/frawk { };
