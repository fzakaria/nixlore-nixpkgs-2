From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libvori: init at 210412
Date: Fri, 18 Jun 2021 16:03:33 +0000
Message-ID: <127373.patch.724d330510f3@nixpkgs.nixlore.dev>
In-Reply-To: <127373@nixpkgs.nixlore.dev>
References: <127373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127373/commits/724d330510f3a7d6f71ee5c990870e7cb6abf4e1
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libvori: use original server
---
 .../development/libraries/libvori/default.nix | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/libraries/libvori/default.nix

diff --git a/pkgs/development/libraries/libvori/default.nix b/pkgs/development/libraries/libvori/default.nix
new file mode 100644
index 000000000000..a75c9d241f8e
--- /dev/null
+++ b/pkgs/development/libraries/libvori/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, lib, fetchurl, cmake } :
+
+stdenv.mkDerivation rec {
+  pname = "libvori";
+  version = "210412";
+
+  nativeBuildInputs = [ cmake ];
+
+  src = fetchurl {
+    url = "https://brehm-research.de/files/${pname}-${version}.tar.gz";
+    sha256 = "1b4hpwibf3k7gl6n984l3wdi0zyl2fmpz84m9g2di4yhm6p8c61k";
+  };
+
+  meta = with lib; {
+    description = "Library for Voronoi intergration of electron densities";
+    homepage = "https://brehm-research.de/libvori.php";
+    license = with licenses; [ lgpl3Only ];
+    platforms = platforms.unix;
+    maintainers = [ maintainers.sheepforce ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c853ce2d793..0133e09e77ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16993,6 +16993,8 @@ in
 
   libvorbis = callPackage ../development/libraries/libvorbis { };
 
+  libvori = callPackage ../development/libraries/libvori { };
+
   libwebcam = callPackage ../os-specific/linux/libwebcam { };
 
   libwebp = callPackage ../development/libraries/libwebp { };
