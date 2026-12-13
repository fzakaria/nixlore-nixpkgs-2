From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] docbook2x: added __structuredAttrs = true
Date: Sun, 13 Dec 2026 11:35:12 +0000
Message-ID: <601807.patch.b80e0c0a46ee@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/b80e0c0a46ee8bad4f21e7fe6de739c394bcd344
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook2x/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/do/docbook2x/package.nix b/pkgs/by-name/do/docbook2x/package.nix
index 3413918f9499..bd19b0146dcc 100644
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
@@ -98,5 +102,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     homepage = "https://docbook2x.sourceforge.net/";
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ guelakais ];
   };
 })
