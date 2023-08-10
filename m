From: "Kazutoshi Noguchi" <noguchi.kazutosi+Az0Gjft4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] softether: add platforms
Date: Thu, 10 Aug 2023 05:25:17 +0000
Message-ID: <248287.patch.f4fb7309a4b4@nixpkgs.nixlore.dev>
In-Reply-To: <248287@nixpkgs.nixlore.dev>
References: <248287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248287/commits/f4fb7309a4b4e711e3dccf4462d448a207d0b22e
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/softether/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/softether/default.nix b/pkgs/servers/softether/default.nix
index a0742aa39762..d7a800384b3f 100644
--- a/pkgs/servers/softether/default.nix
+++ b/pkgs/servers/softether/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub
-, openssl, readline, ncurses, zlib
+, openssl, readline, ncurses, zlib, libpcap, libiconv
 , dataDir ? "/var/lib/softether"
 , removeRegionLock ? false }:
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     ./remove-region-lock.patch
   ];
 
-  buildInputs = [ openssl readline ncurses zlib ];
+  buildInputs = [ openssl readline ncurses zlib ] ++ lib.optionals stdenv.isDarwin [ libpcap libiconv ];
 
   preConfigure = ''
     ./configure
@@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.softether.org/";
     license = licenses.asl20;
     maintainers = [ maintainers.rick68 ];
-    platforms = [ "x86_64-linux" ];
+    platforms = intersectLists (platforms.linux ++ platforms.freebsd ++ platforms.darwin ++ platforms.openbsd) (platforms.x86 ++ platforms.arm ++ platforms.aarch64 ++ platforms.mips ++ platforms.power);
+    broken = stdenv.isDarwin;
   };
 }
