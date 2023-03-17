From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cista: init at 0.13
Date: Fri, 17 Mar 2023 12:16:19 +0000
Message-ID: <221640.patch.7d32101a66f6@nixpkgs.nixlore.dev>
In-Reply-To: <221640@nixpkgs.nixlore.dev>
References: <221640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221640/commits/7d32101a66f68f13be396677830cf2ffc514dd66
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cista/default.nix | 25 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/cista/default.nix

diff --git a/pkgs/development/libraries/cista/default.nix b/pkgs/development/libraries/cista/default.nix
new file mode 100644
index 000000000000..a7aae63ccb8f
--- /dev/null
+++ b/pkgs/development/libraries/cista/default.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchFromGitHub, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "cista";
+  version = "0.13";
+
+  src = fetchFromGitHub {
+    owner = "felixguendling";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-dQOVmKRXfApN0QRx/PmLVzeCGppFJBnNWIOoLbDbrds=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [ "-DCISTA_INSTALL=ON" ];
+
+  meta = with lib; {
+    homepage = "https://cista.rocks";
+    description = "A simple, high-performance, zero-copy C++ serialization & reflection library";
+    license = licenses.mit;
+    maintainers = with maintainers; [ candyc1oud ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd5b476b01fb..7a25a92d3a27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19447,6 +19447,8 @@ with pkgs;
 
   cimg = callPackage  ../development/libraries/cimg { };
 
+  cista = callPackage ../development/libraries/cista { };
+
   cjose = callPackage ../development/libraries/cjose { };
 
   scmccid = callPackage ../development/libraries/scmccid { };
