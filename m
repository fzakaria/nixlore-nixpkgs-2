From: "Fabian Page" <fabian.page@sbb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdt-language-server: 1.20.0 -> 1.21.0
Date: Thu, 30 Mar 2023 10:58:39 +0000
Message-ID: <223898.patch.a566bad55298@nixpkgs.nixlore.dev>
In-Reply-To: <223898@nixpkgs.nixlore.dev>
References: <223898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223898/commits/a566bad55298846d80f3d54652a66c0a81a4eb4e
X-GitHub-Login: fabianpage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../language-servers/jdt-language-server/default.nix      | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/language-servers/jdt-language-server/default.nix b/pkgs/development/tools/language-servers/jdt-language-server/default.nix
index 6d77d43accc5..af1c972a26c0 100644
--- a/pkgs/development/tools/language-servers/jdt-language-server/default.nix
+++ b/pkgs/development/tools/language-servers/jdt-language-server/default.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation rec {
   pname = "jdt-language-server";
-  version = "1.20.0";
-  timestamp = "202302201605";
+  version = "1.21.0";
+  timestamp = "202303161431";
 
   src = fetchurl {
     url = "https://download.eclipse.org/jdtls/milestones/${version}/jdt-language-server-${version}-${timestamp}.tar.gz";
-    sha256 = "sha256-5izNGPZ3jXtJEPWIFzrwZsNi8esxh4PUn7xIWp4TV2U=";
+    sha256 = "sha256-c8RDSvOgLbl05LDNelKgQXucbJnjJ7GVcut6mVT6GjA=";
   };
 
   sourceRoot = ".";
@@ -49,7 +49,6 @@ stdenv.mkDerivation rec {
       #   -Declipse.application=org.eclipse.jdt.ls.core.id1
       #   -Dosgi.bundles.defaultStartLevel=4
       #   -Declipse.product=org.eclipse.jdt.ls.core.product
-      #   -noverify
       #   --add-modules=ALL-SYSTEM
       #   --add-opens java.base/java.util=ALL-UNNAMED
       #   --add-opens java.base/java.lang=ALL-UNNAMED
@@ -85,7 +84,6 @@ stdenv.mkDerivation rec {
         --add-flags "-Dosgi.checkConfiguration=true" \
         --add-flags "-Dosgi.configuration.cascaded=true" \
         --add-flags "-Dlog.level=ALL" \
-        --add-flags "-noverify" \
         --add-flags "\$JAVA_OPTS" \
         --add-flags "-jar $launcher" \
         --add-flags "--add-modules=ALL-SYSTEM" \
