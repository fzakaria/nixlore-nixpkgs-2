From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] marker: 2020.04.04.2 -> 2023.05.02
Date: Sat, 17 Jun 2023 20:26:45 +0000
Message-ID: <238319.patch.d8cd7961b8f0@nixpkgs.nixlore.dev>
In-Reply-To: <238319@nixpkgs.nixlore.dev>
References: <238319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238319/commits/d8cd7961b8f0740925eb9d859cf9341de447d604
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/marker/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/marker/default.nix b/pkgs/applications/editors/marker/default.nix
index 93b8dabb6814..8af1921f4d64 100644
--- a/pkgs/applications/editors/marker/default.nix
+++ b/pkgs/applications/editors/marker/default.nix
@@ -9,20 +9,20 @@
 , gtk3
 , gtksourceview
 , gtkspell3
-, webkitgtk
+, webkitgtk_4_1
 , pandoc
 }:
 
 stdenv.mkDerivation rec {
   pname = "marker";
-  version = "2020.04.04.2";
+  version = "2023.05.02";
 
   src = fetchFromGitHub {
     owner = "fabiocolacio";
     repo = "Marker";
     rev = version;
     fetchSubmodules = true;
-    sha256 = "sha256-wLR1FQqlLA02ed/JoAcxRHhIVua1FibAee1PC2zOPOM=";
+    sha256 = "sha256-HhDhigQ6Aqo8R57Yrf1i69sM0feABB9El5R5OpzOyB0=";
   };
 
   nativeBuildInputs = [
@@ -37,13 +37,17 @@ stdenv.mkDerivation rec {
     gtk3
     gtksourceview
     gtkspell3
-    webkitgtk
+    webkitgtk_4_1
     pandoc
   ];
 
+  postPatch = ''
+    meson rewrite kwargs set project / version '${version}'
+  '';
+
   meta = with lib; {
     homepage = "https://fabiocolacio.github.io/Marker/";
-    description = "Markdown editor for the Linux desktop";
+    description = "Markdown editor for the Linux desktop made with GTK3";
     maintainers = with maintainers; [ trepetti ];
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
