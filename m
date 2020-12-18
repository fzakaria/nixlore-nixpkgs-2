From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyoxisizer: init at 0.10.3
Date: Fri, 18 Dec 2020 22:29:03 +0000
Message-ID: <107175.patch.be9e01e7e01f@nixpkgs.nixlore.dev>
In-Reply-To: <107175@nixpkgs.nixlore.dev>
References: <107175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107175/commits/be9e01e7e01f59480408723fa712a3e608c1a865
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/development/tools/pyoxidizer/default.nix | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/tools/pyoxidizer/default.nix

diff --git a/pkgs/development/tools/pyoxidizer/default.nix b/pkgs/development/tools/pyoxidizer/default.nix
new file mode 100644
index 000000000000..cdf559b5f450
--- /dev/null
+++ b/pkgs/development/tools/pyoxidizer/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, pkg-config
+, python38
+, openssl
+, rustPlatform
+, fetchFromGitHub
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "PyOxidizer";
+  version = "0.10.3";
+
+  src = fetchFromGitHub {
+    owner = "indygreg";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "07hd00nyg1mbjlg8241ci5w6clqchcrlmld2vy4nca26j5b4k46k";
+  };
+
+  cargoSha256 = "14k81n56w29fdwm1bwbsmb3p7nawjbvfrqg2p74a0bz33hq5iby3";
+  depsBuildBuild = [ openssl pkg-config python38 ];
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A utility for producing binaries that embed Python";
+    homepage = "https://github.com/indygreg/PyOxidizer";
+    license = licenses.mpl20;
+    maintainer = with maintainers; [ matthiasbeyer ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb49cde2e6bb..db9f2fe7ddd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16220,6 +16220,8 @@ in
 
   pyotherside = libsForQt5.callPackage ../development/libraries/pyotherside {};
 
+  pyoxidizer = callPackage ../development/tools/pyoxidizer { };
+
   re2 = callPackage ../development/libraries/re2 { };
 
   qbs = libsForQt5.callPackage ../development/tools/build-managers/qbs { };
