From: "Berk D. Demir" <bdd@mindcast.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blisp: init at 0.0.4
Date: Fri, 21 Apr 2023 17:53:31 +0000
Message-ID: <227474.patch.2bc26c6c886e@nixpkgs.nixlore.dev>
In-Reply-To: <227474@nixpkgs.nixlore.dev>
References: <227474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227474/commits/2bc26c6c886eea3ec29a06f6ddd2c488da11f8c7
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An In-System Programming (ISP) tool for Bouffalo Labs RISC-V MCUs.

Used for flashing BL60x, BL61x, BL70x, BL808 SoCs, and products using
corresponding MCUs, like Pinecil V2.
---
 pkgs/development/tools/misc/blisp/default.nix | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/tools/misc/blisp/default.nix

diff --git a/pkgs/development/tools/misc/blisp/default.nix b/pkgs/development/tools/misc/blisp/default.nix
new file mode 100644
index 000000000000..144d27d910d3
--- /dev/null
+++ b/pkgs/development/tools/misc/blisp/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, IOKit
+, testers
+, blisp
+,
+}:
+let
+  version = "0.0.4";
+in
+stdenv.mkDerivation {
+  pname = "blisp";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "pine64";
+    repo = "blisp";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    sha256 = "sha256-FT0CsxPKKWx4vg6f9woc15jgJj9P4fTAzW+s+ClzkwE=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [ "-DBLISP_BUILD_CLI=ON" ];
+
+  buildInputs = lib.optionals stdenv.isDarwin [ IOKit ];
+
+  passthru.tests.version = testers.testVersion {
+    package = blisp;
+    command = "blisp --version";
+    version = "v${version}";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/pine64/blisp";
+    description = "An In-System Programming (ISP) tool for Bouffalo Labs RISC-V MCUs";
+    longDescription = ''
+      In-System Programming (ISP) CLI tool for Bouffalo Labs RISC-V MCUs.
+
+      Used for flashing BL60x, BL61x, BL70x, BL808 SoCs, and products using corresponding MCUs, like Pinecil V2.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ bdd ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a6bae3f8b7a..9a60258342a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18876,6 +18876,10 @@ with pkgs;
 
   blackmagic = callPackage ../development/embedded/blackmagic { };
 
+  blisp = callPackage ../development/tools/misc/blisp {
+    inherit (darwin.apple_sdk.frameworks) IOKit;
+  };
+
   bloaty = callPackage ../development/tools/bloaty { };
 
   bloomrpc = callPackage ../development/web/bloomrpc { };
