From: "Sukant Hajra" <rrudbskr5g@snkmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansifilter: extend build to include Darwin
Date: Fri, 26 Jun 2020 02:38:34 +0000
Message-ID: <91532.patch.56f19490924a@nixpkgs.nixlore.dev>
In-Reply-To: <91532@nixpkgs.nixlore.dev>
References: <91532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91532/commits/56f19490924ac25df63f486759d2e534a1955d39
X-GitHub-Login: shajra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All that was required was to use clang++ instead of g++ when compiling for
Darwin.
---
 pkgs/tools/text/ansifilter/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/ansifilter/default.nix b/pkgs/tools/text/ansifilter/default.nix
index 8ebb5cfd059b..00c8c075ed67 100644
--- a/pkgs/tools/text/ansifilter/default.nix
+++ b/pkgs/tools/text/ansifilter/default.nix
@@ -12,6 +12,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ boost lua ];
 
+  postPatch = ''
+    substituteInPlace src/makefile --replace "CC=g++" "CC=c++"
+  '';
+
   makeFlags = [
     "PREFIX=${placeholder "out"}"
     "conf_dir=/etc/ansifilter"
@@ -26,6 +30,6 @@ stdenv.mkDerivation rec {
     homepage = "http://www.andre-simon.de/doku/ansifilter/en/ansifilter.php";
     license = licenses.gpl3;
     maintainers = [ maintainers.Adjective-Object ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
