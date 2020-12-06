From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lighthouse-ethereum-bin: init at 1.4.0
Date: Sun, 06 Dec 2020 13:32:04 +0000
Message-ID: <106063.patch.fe31e2821da3@nixpkgs.nixlore.dev>
In-Reply-To: <106063@nixpkgs.nixlore.dev>
References: <106063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106063/commits/fe31e2821da3489ac335bc0a99c13e7c48300211
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/lighthouse/bin.nix            | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/blockchains/lighthouse/bin.nix

diff --git a/pkgs/applications/blockchains/lighthouse/bin.nix b/pkgs/applications/blockchains/lighthouse/bin.nix
new file mode 100644
index 000000000000..6e85e11e12ac
--- /dev/null
+++ b/pkgs/applications/blockchains/lighthouse/bin.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv
+, fetchurl
+, autoPatchelfHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lighthouse-bin";
+  version = "1.4.0";
+
+  src = fetchurl {
+    url = "https://github.com/sigp/lighthouse/releases/download/v${version}/lighthouse-v${version}-x86_64-unknown-linux-gnu-portable.tar.gz";
+    sha256 = "054d792g7lyv6g40d2qgg47d20881m5xidifk0fiw2aa21zbv9lm";
+  };
+
+  # Work around the "unpacker appears to have produced no directories"
+  # case that happens when the archive doesn't have a subdirectory.
+  setSourceRoot = "sourceRoot=$(pwd)";
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [ stdenv.cc.cc.lib ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -m755 -D lighthouse $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "An open-source Ethereum 2.0 client, written in Rust.";
+    homepage = "https://github.com/sigp/lighthouse";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ bachp ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7619b7e9666..1b22a4d90364 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28326,6 +28326,7 @@ in
   ledger-live-desktop = callPackage ../applications/blockchains/ledger-live-desktop { };
 
   lighthouse-ethereum = callPackage ../applications/blockchains/lighthouse { };
+  lighthouse-ethereum-bin = callPackage ../applications/blockchains/lighthouse/bin.nix { };
 
   lightning-loop = callPackage ../applications/blockchains/lightning-loop { };
 
