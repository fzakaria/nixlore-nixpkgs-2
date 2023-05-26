From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-filters: 1.28.15 -> 1.28.17
Date: Fri, 26 May 2023 20:11:23 +0000
Message-ID: <234291.patch.5e99b338b715@nixpkgs.nixlore.dev>
In-Reply-To: <234291@nixpkgs.nixlore.dev>
References: <234291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234291/commits/5e99b338b715030b57eb8f249c9949cf97703b05
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b5de94e8a7b98669fa56d79275e289de83b7a11e)
---
 pkgs/misc/cups/filters.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/cups/filters.nix b/pkgs/misc/cups/filters.nix
index 208a422a7dec..c1654782db26 100644
--- a/pkgs/misc/cups/filters.nix
+++ b/pkgs/misc/cups/filters.nix
@@ -13,6 +13,7 @@
 , gnugrep
 , gnused
 , ijs
+, libexif
 , libjpeg
 , liblouis
 , libpng
@@ -34,11 +35,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "cups-filters";
-  version = "1.28.15";
+  version = "1.28.17";
 
   src = fetchurl {
-    url = "https://openprinting.org/download/cups-filters/${pname}-${version}.tar.xz";
-    sha256 = "sha256-qQfsdp+7cu+/v5tUCyUKCOM7bjc6inw0P5hA+6TQR4s=";
+    url = "https://github.com/OpenPrinting/cups-filters/releases/download/${version}/${pname}-${version}.tar.xz";
+    hash = "sha256-Jwo3UqlgNoqpnUMftdNPQDmyrJQ8V22EBhLR2Bhcm7k=";
   };
 
   patches = [
@@ -57,6 +58,7 @@ stdenv.mkDerivation rec {
     fontconfig
     ghostscript
     ijs
+    libexif
     libjpeg
     liblouis # braille embosser support
     libpng
