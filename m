From: "Georgy Kibardin" <georgy@kibardin.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-xcb: Fix broken build
Date: Tue, 07 Feb 2023 18:53:45 +0000
Message-ID: <215178.patch.ed0fc947c85f@nixpkgs.nixlore.dev>
In-Reply-To: <215178@nixpkgs.nixlore.dev>
References: <215178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215178/commits/ed0fc947c85f6019e9dcbbcdfafcb46e5332b5b4
X-GitHub-Login: shashurup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build process doesn't seem to produce expected results - it lacks
actual guile module contents, i.e. go and/or scm files
---
 pkgs/development/guile-modules/guile-xcb/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/guile-modules/guile-xcb/default.nix b/pkgs/development/guile-modules/guile-xcb/default.nix
index ba66635be50c..40deb01494c1 100644
--- a/pkgs/development/guile-modules/guile-xcb/default.nix
+++ b/pkgs/development/guile-modules/guile-xcb/default.nix
@@ -26,10 +26,12 @@ stdenv.mkDerivation rec {
   ];
 
   configureFlags = [
-    "--with-guile-site-dir=$out/share/guile/site"
-    "--with-guile-site-ccache-dir=$out/share/guile/site"
+    "--with-guile-site-dir=${placeholder "out"}/share/guile/site"
+    "--with-guile-site-ccache-dir=${placeholder "out"}/share/guile/site"
   ];
 
+  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
+
   meta = with lib; {
     homepage = "https://github.com/mwitmer/guile-xcb";
     description = "XCB bindings for Guile";
