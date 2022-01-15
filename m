From: "Jochen Kiemes" <jochen@kiemes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] wg-netmanager: init at 0.3.6
Date: Sat, 15 Jan 2022 22:07:41 +0000
Message-ID: <155149.patch.ebd7d953a33f@nixpkgs.nixlore.dev>
In-Reply-To: <155149@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149/commits/ebd7d953a33fac20975d9db99b2f423956ba09f8
X-GitHub-Login: gin66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/wg-netmanager/default.nix      | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/tools/networking/wg-netmanager/default.nix

diff --git a/pkgs/tools/networking/wg-netmanager/default.nix b/pkgs/tools/networking/wg-netmanager/default.nix
new file mode 100644
index 000000000000..cea545f82672
--- /dev/null
+++ b/pkgs/tools/networking/wg-netmanager/default.nix
@@ -0,0 +1,40 @@
+# Test compilation/test with:
+#   nix build -f ~/src/nixpkgs wg-netmanager
+#
+# Test execution with:
+#   nix-env -f ~/src/nixpkgs -iA wg-netmanager
+
+{ lib, stdenv, fetchFromGitHub, rustPlatform, darwin }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "wg-netmanager";
+  version = "0.3.6";
+
+  src = fetchFromGitHub {
+    owner = "gin66";
+    repo = "wg_netmanager";
+    rev = "wg_netmanager-v${version}";
+    sha256 = "0r0c7jv06rmm8qaxiax93nq0z1lpmsblg1b3nfyxmv4fwxc00xsn";
+  };
+
+  # related to the Cargo.lock file
+  cargoSha256 = "0n258nycmpyb7ysrgsf0rx7mgpqjnjd3wf64dgrj12s4zphmy4as";
+
+  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
+
+  # Testing this project requires sudo, Docker and network access, etc.
+  doCheck = true;
+
+  # Test 01 tries to create a wireguard interface, which requires ip.
+  # No idea, how to include ip during testing
+  checkFlags = "--test 02_";
+
+  meta = with lib; {
+    description = "Wireguard network manager";
+    longDescription = "Wireguard network manager, written in rust, simplifies the setup of wireguard nodes, identifies short connections between nodes residing in the same subnet, identifies unreachable aka dead nodes and maintains the routes between all nodes automatically. To achieve this, wireguard network manager needs to be running on each node.";
+    homepage = "https://github.com/gin66/wg_netmanager";
+    license = licenses.mit;
+    maintainers = with maintainers; [ gin66 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82bd5f88666f..5b9a7d3deca8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10762,6 +10762,8 @@ with pkgs;
 
   wg-friendly-peer-names = callPackage ../tools/networking/wg-friendly-peer-names { };
 
+  wg-netmanager = callPackage ../tools/networking/wg-netmanager { };
+
   woff2 = callPackage ../development/web/woff2 { };
 
   woof = callPackage ../tools/misc/woof { };
