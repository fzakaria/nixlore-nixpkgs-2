From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mousai: init at 0.2.0
Date: Sun, 04 Apr 2021 19:42:43 +0000
Message-ID: <118498.patch.579f19c152e9@nixpkgs.nixlore.dev>
In-Reply-To: <118498@nixpkgs.nixlore.dev>
References: <118498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118498/commits/579f19c152e966379a7a7cedd5335b9ccac89a20
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mousai/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/mousai/default.nix b/pkgs/applications/audio/mousai/default.nix
index fbcd6968fc6d..87bd51c0eef1 100644
--- a/pkgs/applications/audio/mousai/default.nix
+++ b/pkgs/applications/audio/mousai/default.nix
@@ -1,5 +1,5 @@
 { lib
-, fetchurl
+, fetchFromGitHub
 , meson
 , ninja
 , pkg-config
@@ -17,9 +17,11 @@ python3.pkgs.buildPythonApplication rec {
   version = "0.2.0";
   format = "other";
 
-  src = fetchurl {
-    url = "https://github.com/SeaDve/Mousai/archive/refs/tags/v${version}.tar.gz";
-    sha256 = "1lzlrj1q2vcg6k9gilxj2b3z6d0iaqwn60iwi48v5blwjdaqr96v";
+  src = fetchFromGitHub {
+    owner = "SeaDve";
+    repo = "Mousai";
+    rev = "v${version}";
+    sha256 = "10g3wj9yy15yzyfa1l96i97i3k6blm064p49hn7hp001cmc3w045";
   };
 
   nativeBuildInputs = [
@@ -30,6 +32,7 @@ python3.pkgs.buildPythonApplication rec {
     gobject-introspection
     python3
     desktop-file-utils
+    python3.pkgs.wrapPython
   ];
 
   buildInputs = [
@@ -49,6 +52,10 @@ python3.pkgs.buildPythonApplication rec {
     requests
   ];
 
+  preFixup = ''
+    wrapPythonPrograms
+  '';
+
   postPatch = ''
     chmod +x build-aux/meson/postinstall.py
     patchShebangs build-aux/meson/postinstall.py
