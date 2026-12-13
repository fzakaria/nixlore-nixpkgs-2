From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] docbook2x: added __structuredAttrs = true
Date: Sun, 13 Dec 2026 11:35:17 +0000
Message-ID: <601807.patch.bcc28298b65b@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/bcc28298b65bbef14d406a2a42406079ce21cf42
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook2x/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/do/docbook2x/package.nix b/pkgs/by-name/do/docbook2x/package.nix
index dbf3b3d49c86..e56bf7fea17a 100644
--- a/pkgs/by-name/do/docbook2x/package.nix
+++ b/pkgs/by-name/do/docbook2x/package.nix
@@ -29,7 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
   # writes its output to stdout instead of creating a file.
   patches = [ ./db2x_texixml-to-stdout.patch ];
 
+  __structuredAttrs = true;
+
   strictDeps = true;
+
   nativeBuildInputs = [
     makeWrapper
     perlPackages.perl
@@ -37,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxslt
     iconv
   ];
+
   buildInputs = [
     groff
     libxml2
@@ -100,5 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     homepage = "https://docbook2x.sourceforge.net/";
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ guelakais ];
   };
 })
