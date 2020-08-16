From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] openvr: init at 1.12.5
Date: Sun, 16 Aug 2020 22:54:55 +0000
Message-ID: <95627.patch.a2a8eae20a6f@nixpkgs.nixlore.dev>
In-Reply-To: <95627@nixpkgs.nixlore.dev>
References: <95627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95627/commits/a2a8eae20a6fa48b9fa8917110c2d5b9714e77f7
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openvr/default.nix | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/openvr/default.nix

diff --git a/pkgs/development/libraries/openvr/default.nix b/pkgs/development/libraries/openvr/default.nix
new file mode 100644
index 000000000000..d8aaa4c12ecc
--- /dev/null
+++ b/pkgs/development/libraries/openvr/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, cmake, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  pname = "openvr";
+  version = "1.12.5";
+
+  src = fetchFromGitHub {
+    owner = "ValveSoftware";
+    repo = "openvr";
+    rev = "v${version}";
+    sha256 = "1v85qrhgdrmzall4f533l8qw5fbjkkkgw99dmj78hwnz5jbk4rd2";
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+
+  meta = with stdenv.lib; {
+    description = "OpenVR SDK";
+    longDescription = ''
+      OpenVR is an API and runtime that allows access to VR hardware from multiple vendors
+      without requiring that applications have specific knowledge of the hardware they are
+      targeting. This repository is an SDK that contains the API and samples. The runtime
+      is under SteamVR in Tools on Steam.
+    '';
+    license = licenses.bsd3;
+    homepage = "http://steamvr.com";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ nyanloutre ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 227cdccaec1f..f6ce15eae4f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19581,6 +19581,8 @@ with pkgs;
 
   openvdb = callPackage ../development/libraries/openvdb {};
 
+  openvr = callPackage ../development/libraries/openvr {};
+
   inherit (callPackages ../development/libraries/libressl { })
     libressl_3_4;
 
