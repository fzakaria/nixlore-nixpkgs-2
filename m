From: "Wesley Liao" <wes@wesliao.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnifalcon: init at 1.1
Date: Thu, 13 Aug 2020 17:08:51 +0000
Message-ID: <95355.patch.885b4d95edbf@nixpkgs.nixlore.dev>
In-Reply-To: <95355@nixpkgs.nixlore.dev>
References: <95355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95355/commits/885b4d95edbf2958793f209e8a1fd85bdbc38146
X-GitHub-Login: wesleysliao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../libraries/libnifalcon/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/libraries/libnifalcon/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4660b7a1cada..fab040ec4b33 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8779,6 +8779,12 @@
     email = "kirill.wedens@gmail.com";
     name = "wedens";
   };
+  wesliao = {
+    email = "wesliao@iu.edu";
+    github = "wesleysliao";
+    githubId = 6721004;
+    name = "Wesley Liao";
+  };
   WhittlesJr = {
     email = "alex.joseph.whitt@gmail.com";
     github = "WhittlesJr";
diff --git a/pkgs/development/libraries/libnifalcon/default.nix b/pkgs/development/libraries/libnifalcon/default.nix
new file mode 100644
index 000000000000..d1114991d5db
--- /dev/null
+++ b/pkgs/development/libraries/libnifalcon/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, cmake, doxygen, libusb1, pkgconfig, expat }:
+
+stdenv.mkDerivation rec {
+  name = "libnifalcon-1.1";
+
+  src = fetchFromGitHub {
+    owner = "libnifalcon";
+    repo = "libnifalcon";
+    rev = "c1546ec8d9a94b3be7d74f8ba9f1a121a0ebb0c2";
+    sha256 = "1gp2cf56rlnlw785vl90w6scpknajw2mdny26yqlx5yl277x9b9s";
+  };
+
+  buildInputs = [ cmake libusb1 doxygen pkgconfig expat ];
+  outputs = [ "out" "dev" ];
+
+  meta = with stdenv.lib; {
+    homepage = "http://qdot.github.com/libnifalcon/";
+    description = "Open source drivers for the Novint Falcon haptic controller";
+    license = licenses.bsd3;
+
+    longDescription =
+      ''libnifalcon is a development library for the NovInt Falcon,
+        and is an open source, crossplatform alternative to NovInt’s SDK.
+
+        libnifalcon provides basic functionality to connect to the falcon and
+        load firmware to the internal microcontroller. In addition, it comes
+        with sample functionality made available through the firmware available
+        in NovInt’s drivers (the novint.bin file in TestUtilties and the
+        nifalcon_test_fw files for the library source). This firmware is
+        distributed in the firmware directory of the source distribution, and
+        is required for the findfalcons utility to run.
+      '';
+
+    maintainers = with maintainers; [ wesliao ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79a8951e8ab8..3194e255131a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13636,6 +13636,8 @@ in
 
   libnih = callPackage ../development/libraries/libnih { };
 
+  libnifalcon = callPackage ../development/libraries/libnifalcon { };
+
   libnova = callPackage ../development/libraries/libnova { };
 
   libnxml = callPackage ../development/libraries/libnxml { };
