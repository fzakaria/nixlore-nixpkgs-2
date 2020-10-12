From: "Patrick Elliott" <patrick.d.elliott@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated slade
Date: Mon, 12 Oct 2020 15:20:05 +0000
Message-ID: <100339.patch.6f4ac7f96f12@nixpkgs.nixlore.dev>
In-Reply-To: <100339@nixpkgs.nixlore.dev>
References: <100339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100339/commits/6f4ac7f96f1285e30c918611d681d4683c005077
X-GitHub-Login: patrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/slade/git.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/slade/git.nix b/pkgs/applications/misc/slade/git.nix
index 1eaf907b7edf..c0c20446a505 100644
--- a/pkgs/applications/misc/slade/git.nix
+++ b/pkgs/applications/misc/slade/git.nix
@@ -1,18 +1,20 @@
-{ stdenv, fetchFromGitHub, cmake, pkgconfig, wxGTK, gtk2, sfml, fluidsynth, curl, freeimage, ftgl, glew, zip }:
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, wxGTK30-gtk3, gtk3, sfml, fluidsynth, curl, freeimage, ftgl, glew, zip, lua, fmt, mpg123, wrapGAppsHook }:
 
-stdenv.mkDerivation {
-  name = "slade-git-3.1.2.2018.01.29";
+let
+  wxGTK = wxGTK30-gtk3.override { withGtk2 = false; withWebKit = true; };
+in stdenv.mkDerivation {
+  name = "slade-git-3.2.0.2020.08.21";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
-    rev = "f7409c504b40c4962f419038db934c32688ddd2e";
-    sha256 = "14icxiy0r9rlcc10skqs1ylnxm1f0f3irhzfmx4sazq0pjv5ivld";
+    rev = "b247aab888afe1127f963f5572d81a8985a55446";
+    sha256 = "1qvfs9j5hnyi9i1qdyvyfijk1dg2j5j4i1l6i84anzd191c5hpzm";
   };
 
-  cmakeFlags = ["-DNO_WEBVIEW=1"];
-  nativeBuildInputs = [ cmake pkgconfig zip ];
-  buildInputs = [ wxGTK gtk2 sfml fluidsynth curl freeimage ftgl glew ];
+  cmakeFlags = [ "-DwxWidgets_CONFIG_EXECUTABLE=${wxGTK.out}/bin/wx-config" ];
+  nativeBuildInputs = [ cmake pkgconfig zip wrapGAppsHook ];
+  buildInputs = [ wxGTK gtk3 sfml fluidsynth curl freeimage ftgl glew lua fmt mpg123 ];
 
   enableParallelBuilding = true;
 
