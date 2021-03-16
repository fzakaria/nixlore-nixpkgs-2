From: "storvik" <petterstorvik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libplctag: use fetchFromGitHub
Date: Tue, 16 Mar 2021 21:10:13 +0000
Message-ID: <116552.patch.b134d81781ce@nixpkgs.nixlore.dev>
In-Reply-To: <116552@nixpkgs.nixlore.dev>
References: <116552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116552/commits/b134d81781cea2a49df17ee8f9c3c32c3069a3a5
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libplctag/default.nix            | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/libplctag/default.nix b/pkgs/development/libraries/libplctag/default.nix
index 2408364d5632..b7249f364e24 100644
--- a/pkgs/development/libraries/libplctag/default.nix
+++ b/pkgs/development/libraries/libplctag/default.nix
@@ -1,25 +1,27 @@
 { lib
 , stdenv
 , cmake
-, fetchurl
+, fetchFromGitHub
 }:
 
 stdenv.mkDerivation rec {
   pname = "libplctag";
   version = "2.3.5";
 
-  nativeBuildInputs = [ cmake ];
-
-  src = fetchurl {
-    url = "https://github.com/libplctag/libplctag/archive/v${version}.tar.gz";
-    sha256 = "16azdxyl82js17xcav7v23zvi64w72181wylj489zim9x5h5sxsr";
+  src = fetchFromGitHub {
+    owner = "libplctag";
+    repo = "libpcltag";
+    rev = "v${version}";
+    sha256 = "0brmzr863chybm5y0q5hld5mhf6kx0bl4dddr7j69adlraak7x6s";
   };
 
+  nativeBuildInputs = [ cmake ];
+
   meta = with lib; {
     homepage = "https://github.com/libplctag/libplctag";
     description = "Library that uses EtherNet/IP or Modbus TCP to read and write tags in PLCs";
-    license = [ licenses.lgpl2Plus licenses.mpl20 ];
-    maintainers = [ maintainers.petterstorvik ];
+    license = with licenses; [ lgpl2Plus mpl20 ];
+    maintainers = with maintainers; [ petterstorvik ];
     platforms = platforms.all;
   };
 }
