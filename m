From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] klavaro: 3.08 -> 3.09
Date: Wed, 27 May 2020 22:54:09 +0000
Message-ID: <89061.patch.deed24b16602@nixpkgs.nixlore.dev>
In-Reply-To: <89061@nixpkgs.nixlore.dev>
References: <89061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89061/commits/deed24b16602ce7a678dbc8516c78bff6ea7b106
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/klavaro/default.nix |  9 ++++++---
 pkgs/games/klavaro/patch1      | 11 +++++++++++
 2 files changed, 17 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/games/klavaro/patch1

diff --git a/pkgs/games/klavaro/default.nix b/pkgs/games/klavaro/default.nix
index e62c5a182339..1a9d9b11169c 100644
--- a/pkgs/games/klavaro/default.nix
+++ b/pkgs/games/klavaro/default.nix
@@ -2,13 +2,16 @@
 
 stdenv.mkDerivation rec {
   pname = "klavaro";
-  version = "3.08";
+  version = "3.09";
 
   src = fetchurl {
     url = "mirror://sourceforge/klavaro/${pname}-${version}.tar.bz2";
-    sha256 = "0qmvr6d8wshwp0xvk5wbig4vlzxzcxrakhyhd32v8v3s18nhqsrc";
+    sha256 = "12gml7h45b1w9s318h0d5wxw92h7pgajn2kh57j0ak9saq0yb0wr";
   };
 
+  # Fix for https://sourceforge.net/p/klavaro/bugs/56/
+  patches = [ ./patch1 ];
+
   nativeBuildInputs = [ intltool makeWrapper pkgconfig ];
   buildInputs = [ curl gtk3 ];
 
@@ -25,6 +28,6 @@ stdenv.mkDerivation rec {
     homepage = "http://klavaro.sourceforge.net/";
     license = stdenv.lib.licenses.gpl3Plus;
     platforms = stdenv.lib.platforms.linux;
-    maintainers = [stdenv.lib.maintainers.mimame];
+    maintainers = [ stdenv.lib.maintainers.mimame ];
   };
 }
diff --git a/pkgs/games/klavaro/patch1 b/pkgs/games/klavaro/patch1
new file mode 100644
index 000000000000..5cbda317845f
--- /dev/null
+++ b/pkgs/games/klavaro/patch1
@@ -0,0 +1,11 @@
+--- a/src/top10.c
++++ b/src/top10.c
+@@ -845,7 +845,7 @@
+ 		curl_easy_setopt (curl, CURLOPT_WRITEDATA, fh);
+ 		curl_easy_setopt (curl, CURLOPT_SSL_VERIFYPEER, 0L);
+ 		fail = curl_easy_perform (curl);
+-		if (fail) g_message (curl_easy_strerror (fail));
++		if (fail) g_message ("%s", curl_easy_strerror (fail));
+ 		fclose (fh);
+ 	}
+ 	curl_easy_cleanup (curl);
