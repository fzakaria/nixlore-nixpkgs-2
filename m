From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paper-icon-theme: 2018-06-24 -> unstable-2020-03-12
Date: Sun, 14 Nov 2021 13:53:59 +0000
Message-ID: <145936.patch.d234c03de8e3@nixpkgs.nixlore.dev>
In-Reply-To: <145936@nixpkgs.nixlore.dev>
References: <145936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145936/commits/d234c03de8e3d1851f8ca285c96847e4d6682403
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/paper-icon-theme/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/data/icons/paper-icon-theme/default.nix b/pkgs/data/icons/paper-icon-theme/default.nix
index a8eb1a8736d6..9ab6fe1b5895 100644
--- a/pkgs/data/icons/paper-icon-theme/default.nix
+++ b/pkgs/data/icons/paper-icon-theme/default.nix
@@ -1,21 +1,20 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja, gtk3, python3, gnome, gnome-icon-theme, hicolor-icon-theme }:
+{ lib, stdenv, fetchFromGitHub, meson, ninja, gtk3, gnome, gnome-icon-theme, hicolor-icon-theme }:
 
 stdenv.mkDerivation rec {
   pname = "paper-icon-theme";
-  version = "2018-06-24";
+  version = "unstable-2020-03-12";
 
   src = fetchFromGitHub {
     owner = "snwh";
     repo = pname;
-    rev = "c7cd013fba06dd8fd5cdff9f885520e2923266b8";
-    sha256 = "0x45zkjnmbz904df63ph06npbm3phpgck4xwyymx8r8jgrfplk6v";
+    rev = "aa3e8af7a1f0831a51fd7e638a4acb077a1e5188";
+    sha256 = "0x6qzch4rrc8firb1dcf926j93gpqxvd7h6dj5wwczxbvxi5bd77";
   };
 
   nativeBuildInputs = [
     meson
     ninja
     gtk3
-    python3
   ];
 
   propagatedBuildInputs = [
@@ -26,10 +25,6 @@ stdenv.mkDerivation rec {
 
   dontDropIconThemeCache = true;
 
-  postPatch = ''
-    patchShebangs meson/post_install.py
-  '';
-
   postInstall = ''
     # The cache for Paper-Mono-Dark is missing
     gtk-update-icon-cache "$out"/share/icons/Paper-Mono-Dark;
