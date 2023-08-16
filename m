From: "Oliver Richter" <oliver.richter@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libanet init at 0.4.3
Date: Wed, 16 Aug 2023 09:28:59 +0000
Message-ID: <249496.patch.95e9ed07f537@nixpkgs.nixlore.dev>
In-Reply-To: <249496@nixpkgs.nixlore.dev>
References: <249496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249496/commits/95e9ed07f537a455236c49e6f31eac1d7fe07b38
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add libanet as a package. Anet is a networking library for the Ada programming language.

Signed-off-by: Oliver Richter <richter-oliver@gmx.net>
---
 .../development/libraries/libanet/default.nix | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/libraries/libanet/default.nix

diff --git a/pkgs/development/libraries/libanet/default.nix b/pkgs/development/libraries/libanet/default.nix
new file mode 100644
index 000000000000..67aa5180a2c5
--- /dev/null
+++ b/pkgs/development/libraries/libanet/default.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchurl, gnat, gprbuild, glibc }:
+
+stdenv.mkDerivation rec {
+  pname = "libanet";
+  version = "0.4.3";
+
+  src = fetchurl {
+    url = "https://www.codelabs.ch/download/${pname}-${version}.tar.bz2";
+    hash = "sha256-8rQdjng/vHOnMZNjmOSp7mCU45kQmYbeqOLcZEv/abU=";
+  };
+
+  nativeBuildInputs = [
+    gprbuild
+    gnat
+  ];
+
+  makeFlags = [
+    "PREFIX="
+    "DESTDIR=${placeholder "out"}"
+  ];
+
+  dontConfigure = true;
+
+  meta = {
+    homepage = "https://www.codelabs.ch/anet/";
+    description = "Anet is a networking library for the Ada programming language.";
+    platforms = lib.platforms.all;
+    license = lib.licenses.free; #this software uses the GNAT Modified General Public License (GMGPL)
+    maintainers = with lib.maintainers; [ orichter thillux ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4205a0c1bc9..ab933d8d9bae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21411,6 +21411,8 @@ with pkgs;
 
   libhsts = callPackage ../development/libraries/libhsts { };
 
+  libanet = callPackage ../development/libraries/libanet { };
+
   glbinding = callPackage ../development/libraries/glbinding { };
 
   gle = callPackage ../development/libraries/gle { };
