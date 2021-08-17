From: "Matheus de Souza Pessanha" <matheus_pessanha2001@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: download source code
Date: Tue, 17 Aug 2021 18:50:54 +0000
Message-ID: <134516.patch.f5e21352c743@nixpkgs.nixlore.dev>
In-Reply-To: <134516@nixpkgs.nixlore.dev>
References: <134516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134516/commits/f5e21352c7434f35a19cb82cdd22f7ec0cf0bd02
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/jabref/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
index b87e74c256f6..85126785cabf 100644
--- a/pkgs/applications/office/jabref/default.nix
+++ b/pkgs/applications/office/jabref/default.nix
@@ -2,11 +2,13 @@
 , zlib , libX11, libXext, libXi, libXrender, libXtst, libGL, alsa-lib, cairo, freetype, pango, gdk-pixbuf, glib }:
 
 stdenv.mkDerivation rec {
-  version = "5.1";
+  version = "5.3";
   pname = "jabref";
 
-  src = fetchurl {
-    url = "https://github.com/JabRef/jabref/releases/download/v${version}/JabRef-${version}-portable_linux.tar.gz";
+  src = fetchFromGiHub {
+    owner = "JabRef";
+    repo = pname;
+    rev = "v${version}";
     sha256 = "04f612byrq3agzy26byg1sgrjyhcpa8xfj0ssh8dl8d8vnhx9742";
   };
 
@@ -67,6 +69,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.jabref.org";
     license = licenses.gpl2;
     platforms = platforms.unix;
-    maintainers = [ maintainers.gebner ];
+    maintainers = with maintainers; [ gebner matdsoupe ];
   };
 }
