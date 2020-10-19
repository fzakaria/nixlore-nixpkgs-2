From: "Tad Fisher" <tadfisher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] plata-theme: Remove buildInputs; add GTK2 engines to path
Date: Mon, 19 Oct 2020 20:28:20 +0000
Message-ID: <101093.patch.cb39af3ebdf3@nixpkgs.nixlore.dev>
In-Reply-To: <101093@nixpkgs.nixlore.dev>
References: <101093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101093/commits/cb39af3ebdf37f2f8f7d8ea7e78ee84652706e1d
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/plata/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/data/themes/plata/default.nix b/pkgs/data/themes/plata/default.nix
index 69e6f0bb0d2e..d3a01d45c0a3 100644
--- a/pkgs/data/themes/plata/default.nix
+++ b/pkgs/data/themes/plata/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitLab, autoreconfHook, pkg-config, parallel
-, sassc, inkscape, libxml2, glib, gdk-pixbuf, librsvg, gtk-engine-murrine
+, sassc, inkscape, libxml2, glib, gtk2, gtk-engine-murrine
 , cinnamonSupport ? true
 , gnomeFlashbackSupport ? true
 , gnomeShellSupport ? true
@@ -28,8 +28,6 @@ stdenv.mkDerivation rec {
     sha256 = "1sqmydvx36f6r4snw22s2q4dvcyg30jd7kg7dibpzqn3njfkkfag";
   };
 
-  preferLocalBuild = true;
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -42,13 +40,12 @@ stdenv.mkDerivation rec {
   ++ lib.optionals mateSupport [ gtk3 marco ]
   ++ lib.optional telegramSupport zip;
 
-  buildInputs = [
-    gdk-pixbuf
-    librsvg
+  # GTK2 engines must be on the system path at runtime to be loaded.
+  propagatedUserEnvPkgs = [
+    gtk2
+    gtk-engine-murrine
   ];
 
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
   postPatch = "patchShebangs .";
 
   configureFlags =
