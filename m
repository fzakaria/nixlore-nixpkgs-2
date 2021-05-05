From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minipro: init at 0.5
Date: Wed, 05 May 2021 20:48:16 +0000
Message-ID: <121836.patch.8d7d296f7fae@nixpkgs.nixlore.dev>
In-Reply-To: <121836@nixpkgs.nixlore.dev>
References: <121836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121836/commits/8d7d296f7fae5566306561b5cc523cd79891934c
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/tools/misc/minipro/default.nix | 33 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/misc/minipro/default.nix

diff --git a/pkgs/tools/misc/minipro/default.nix b/pkgs/tools/misc/minipro/default.nix
new file mode 100644
index 000000000000..5a75f6d05231
--- /dev/null
+++ b/pkgs/tools/misc/minipro/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, stdenv
+, fetchurl
+, pkg-config, which
+, libusb1
+}:
+
+stdenv.mkDerivation rec {
+  pname = "minipro";
+  version = "0.5";
+
+  src = fetchurl {
+    url = "https://gitlab.com/DavidGriffith/minipro/-/archive/master/minipro-${version}.tar.bz2";
+    sha256 = "sha256-ewLW4PxZaXHfNVyY9xJHcAxGcTL9YejOCIa32xhmSj4=";
+  };
+
+  nativeBuildInputs = [ pkg-config which ];
+  buildInputs = [ libusb1 ];
+
+  makeFlags = [
+    "PREFIX=/"
+    "DESTDIR=${placeholder "out"}"
+    "UDEV_RULES_INSTDIR=${placeholder "out"}/lib/udev/rules.d" "UDEV_DIR=/"
+  ]; 
+
+  meta = with lib; {
+    homepage = "https://gitlab.com/DavidGriffith/minipro/";
+    description = "An open source program for controlling the MiniPRO TL866xx series of chip programmers";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ baloo ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89586589245b..c3ad8773efec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6686,6 +6686,8 @@ in
 
   minetime = callPackage ../applications/office/minetime { };
 
+  minipro = callPackage ../tools/misc/minipro { };
+
   minio-client = callPackage ../tools/networking/minio-client { };
 
   minissdpd = callPackage ../tools/networking/minissdpd { };
