From: "astrocbxy" <chris@cbxy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnfc: 1.7.1 -> 1.8.0
Date: Fri, 13 Aug 2021 18:55:53 +0000
Message-ID: <133805.patch.02b012bbec19@nixpkgs.nixlore.dev>
In-Reply-To: <133805@nixpkgs.nixlore.dev>
References: <133805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133805/commits/02b012bbec1987ade8a234c1ca4585820a56917f
X-GitHub-Login: astrocbxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnfc/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libnfc/default.nix b/pkgs/development/libraries/libnfc/default.nix
index b4daab97388e..72a9ea6f1877 100644
--- a/pkgs/development/libraries/libnfc/default.nix
+++ b/pkgs/development/libraries/libnfc/default.nix
@@ -1,12 +1,14 @@
 { lib, stdenv, fetchurl, libusb-compat-0_1, readline }:
-
+let
+  version = "1.8.0";
+in
 stdenv.mkDerivation {
-  pname = "libnfc";
-  version = "1.7.1";
+  inherit version;
+  pname = "libnfc"
 
   src = fetchurl {
-    url = "http://dl.bintray.com/nfc-tools/sources/libnfc-1.7.1.tar.bz2";
-    sha256 = "0wj0iwwcpmpalyk61aa7yc6i4p9hgdajkrgnlswgk0vnwbc78pll";
+    url = "https://github.com/nfc-tools/libnfc/releases/download/libnfc-${version}/libnfc-${version}.tar.bz2";
+    sha256 = "1m9xpbza648ngn8xiq62hdv4kiq1669v218glvq131s0hqfd76kd";
   };
 
   buildInputs = [ libusb-compat-0_1 readline ];
