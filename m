From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailcap: update mime types
Date: Sat, 27 Aug 2022 20:47:47 +0000
Message-ID: <188537.patch.d3e3fe79af74@nixpkgs.nixlore.dev>
In-Reply-To: <188537@nixpkgs.nixlore.dev>
References: <188537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188537/commits/d3e3fe79af740da28dff16ef3b8c8fc973ff3508
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/mailcap/default.nix            |  4 +++
 .../data/misc/mailcap/update-mime-types.patch | 28 +++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/data/misc/mailcap/update-mime-types.patch

diff --git a/pkgs/data/misc/mailcap/default.nix b/pkgs/data/misc/mailcap/default.nix
index 06c8047e1cab..b5c7df0a82a4 100644
--- a/pkgs/data/misc/mailcap/default.nix
+++ b/pkgs/data/misc/mailcap/default.nix
@@ -9,6 +9,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-Xuou8XswSXe6PsuHr61DGfoEQPgl5Pb7puj6L/64h4U=";
   };
 
+  patches = [
+    ./update-mime-types.patch
+  ];
+
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/data/misc/mailcap/update-mime-types.patch b/pkgs/data/misc/mailcap/update-mime-types.patch
new file mode 100644
index 000000000000..9dc5570a691a
--- /dev/null
+++ b/pkgs/data/misc/mailcap/update-mime-types.patch
@@ -0,0 +1,28 @@
+diff --git a/mime.types b/mime.types
+index 220418f..da0ff88 100644
+--- a/mime.types
++++ b/mime.types
+@@ -198,6 +198,7 @@ application/LXF					lxf
+ application/mac-binhex40			hqx
+ application/macwriteii
+ application/mads+xml				mads
++application/manifest+json			webmanifest
+ application/marc				mrc
+ application/marcxml+xml				mrcx
+ application/mathematica				nb ma mb
+@@ -2076,6 +2077,7 @@ application/x-troff-me				me
+ application/x-troff-ms				ms
+ application/x-ustar				ustar
+ application/x-wais-source			src
++application/x-web-app-manifest+json		webapp
+ application/x-xpinstall				xpi
+ application/x-xspf+xml				xspf
+ application/x-xz				xz
+@@ -2106,6 +2108,7 @@ image/x-xbitmap					xbm
+ image/x-xpixmap					xpm
+ image/x-xwindowdump				xwd
+ text/html-sandboxed				sandboxed
++text/x-component				htc
+ text/x-pod					pod
+ text/x-setext					etx
+ video/webm					webm
