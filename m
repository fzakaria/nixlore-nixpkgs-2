From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] qimgv: 1.0.1 -> 1.0.2
Date: Sat, 16 Oct 2021 14:46:06 +0000
Message-ID: <141883.patch.fd756a5fd183@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/fd756a5fd183a199e49288693b75ae413760249c
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/qimgv/default.nix | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/graphics/qimgv/default.nix b/pkgs/applications/graphics/qimgv/default.nix
index d0eef0c37774..6afe2a38b3ee 100644
--- a/pkgs/applications/graphics/qimgv/default.nix
+++ b/pkgs/applications/graphics/qimgv/default.nix
@@ -2,15 +2,13 @@
 , lib
 , fetchFromGitHub
 , fetchpatch
-
 , cmake
 , pkg-config
-
 , exiv2
 , mpv
 , opencv4
 , qtbase
-, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
+, wrapQtAppsHook
 , qtwayland
 , qt5compat
 , qtimageformats
@@ -22,24 +20,23 @@ mkDerivation rec {
   version = "1.0.2";
 
   src = fetchFromGitHub {
-    name = "${pname}-${version}-source";
     owner = "easymodo";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-YlV/ysm7bdPverpKpanrL+jPVvMtP1paoAm0PREMaww=";
+    sha256 = "YlV/ysm7bdPverpKpanrL+jPVvMtP1paoAm0PREMaww=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
+    wrapQtAppsHook
   ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
     exiv2
     mpv
     opencv4
     qtbase
-    libglvnd libxkbcommon vulkan-headers
     qtwayland
     qt5compat
     qtimageformats
@@ -62,14 +59,6 @@ mkDerivation rec {
     "--prefix LD_LIBRARY_PATH : ${placeholder "out"}/lib"
   ];
 
-  # FIXME qt6: set this automatically when adding buildInputs = [ qtsvg qt5compat ]
-  preConfigure = ''
-    export QT_ADDITIONAL_PACKAGES_PREFIX_PATH="${qtsvg.dev}:${qt5compat.dev}"
-  '';
-
-  # FIXME qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
-  # "" should be the QT_PLUGIN_PATH, which is set in the wrapper for qimgv
-
   meta = with lib; {
     description = "A Qt image viewer with optional video support";
     homepage = "https://github.com/easymodo/qimgv";
