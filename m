From: "Kyle Sferrazza" <git@kylesferrazza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] edencommon: init at 2023.01.30.00
Date: Sun, 17 Jul 2022 02:12:14 +0000
Message-ID: <181787.patch.466ecbbb7717@nixpkgs.nixlore.dev>
In-Reply-To: <181787@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787/commits/466ecbbb77173cb95a699ec664f174114e4b5444
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Andrew Hamon <and.ham95@gmail.com>
---
 .../libraries/edencommon/default.nix          | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/libraries/edencommon/default.nix

diff --git a/pkgs/development/libraries/edencommon/default.nix b/pkgs/development/libraries/edencommon/default.nix
new file mode 100644
index 000000000000..bd61fb603f8b
--- /dev/null
+++ b/pkgs/development/libraries/edencommon/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, lib, cmake, fetchFromGitHub, glog, folly, fmt_8, boost, gtest }:
+
+stdenv.mkDerivation rec {
+  pname = "edencommon";
+  version = "2023.01.30.00";
+
+  src = fetchFromGitHub {
+    owner = "facebookexperimental";
+    repo = "edencommon";
+    rev = "v${version}";
+    sha256 = "sha256-N3/Ey0zrfOfuAaS6qIpEgUUL5GkCZrqpAspJ7OprLPk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = lib.optionals stdenv.isDarwin [
+    "-DCMAKE_OSX_DEPLOYMENT_TARGET=10.14" # For aligned allocation
+  ];
+
+  buildInputs = [
+    glog
+    folly
+    fmt_8
+    boost
+    gtest
+  ];
+
+  meta = with lib; {
+    description = "A shared library for Meta's source control filesystem tools (EdenFS and Watchman)";
+    homepage = "https://github.com/facebookexperimental/edencommon";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ kylesferrazza ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ca442444ac9..aa62ee680397 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19452,6 +19452,8 @@ with pkgs;
 
   editline = callPackage ../development/libraries/editline { };
 
+  edencommon = callPackage ../development/libraries/edencommon { };
+
   eigen = callPackage ../development/libraries/eigen {};
 
   eigen2 = callPackage ../development/libraries/eigen/2.0.nix {};
