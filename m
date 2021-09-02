From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megapixels: Fix schema compilation
Date: Thu, 02 Sep 2021 21:14:52 +0000
Message-ID: <136509.patch.d3631d44ed0f@nixpkgs.nixlore.dev>
In-Reply-To: <136509@nixpkgs.nixlore.dev>
References: <136509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136509/commits/d3631d44ed0f7761bd236bbd24094e116fc482ec
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/megapixels/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/megapixels/default.nix b/pkgs/applications/graphics/megapixels/default.nix
index 9b1377e520c2..c866f2a1da53 100644
--- a/pkgs/applications/graphics/megapixels/default.nix
+++ b/pkgs/applications/graphics/megapixels/default.nix
@@ -4,6 +4,7 @@
 , meson
 , ninja
 , pkg-config
+, glib
 , wrapGAppsHook
 , epoxy
 , gtk4
@@ -35,7 +36,13 @@ stdenv.mkDerivation rec {
     sha256 = "0jnfzwvq58p4ksyifma10i158r2fb7fv72ymibgcxbnx596xpjb2";
   };
 
-  nativeBuildInputs = [ meson ninja pkg-config wrapGAppsHook ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    glib
+    wrapGAppsHook
+  ];
 
   buildInputs = [
     epoxy
@@ -43,6 +50,10 @@ stdenv.mkDerivation rec {
     zbar
   ];
 
+  postInstall = ''
+    glib-compile-schemas $out/share/glib-2.0/schemas
+  '';
+
   preFixup = optionalString (tiffSupport || jpgSupport) ''
     gappsWrapperArgs+=(
       --prefix PATH : ${runtimePath}
