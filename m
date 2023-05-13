From: "cameronfyfe" <cameron.j.fyfe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miden-vm: init at 0.5.0
Date: Sat, 13 May 2023 01:22:11 +0000
Message-ID: <231568.patch.774e29daacd1@nixpkgs.nixlore.dev>
In-Reply-To: <231568@nixpkgs.nixlore.dev>
References: <231568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231568/commits/774e29daacd1a673ba77d03ee7453422e836e5fe
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/miden-vm/default.nix            | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/compilers/miden-vm/default.nix

diff --git a/pkgs/development/compilers/miden-vm/default.nix b/pkgs/development/compilers/miden-vm/default.nix
new file mode 100644
index 000000000000..06241cd7723e
--- /dev/null
+++ b/pkgs/development/compilers/miden-vm/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, fetchCrate
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "miden-vm";
+  version = "0.5.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    sha256 = "vl2IkWpkCVTlxRbzABXWgmLGFdclxO5bBpj9CrMIt2M=";
+  };
+
+  cargoSha256 = "p6rceKpWuu/OGe6dmP5DK+16SQEVZSIWptcGcxgBBcU=";
+
+  buildFeatures = [ "executable" ];
+  checkFeatures = [];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "A STARK-based virtual machine";
+    homepage = "https://polygon.technology/polygon-miden/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ cameronfyfe ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3590495c1e81..9b45b0962614 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22804,6 +22804,8 @@ with pkgs;
 
   micropython = callPackage ../development/interpreters/micropython { };
 
+  miden-vm = callPackage ../development/compilers/miden-vm { };
+
   MIDIVisualizer = darwin.apple_sdk_11_0.callPackage ../applications/audio/midi-visualizer {
     inherit (darwin.apple_sdk_11_0.frameworks) AppKit Cocoa Carbon CoreAudio CoreMIDI CoreServices Kernel;
   };
