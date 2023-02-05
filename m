From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sun, 05 Feb 2023 20:29:02 +0000
Message-ID: <214814.patch.20e25046ff0b@nixpkgs.nixlore.dev>
In-Reply-To: <214814@nixpkgs.nixlore.dev>
References: <214814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214814/commits/20e25046ff0bb544338442137935e413e2368978
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/advi/default.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/advi/default.nix b/pkgs/tools/typesetting/tex/advi/default.nix
index 5cb87dd4bb9d..0be4d4a9574c 100644
--- a/pkgs/tools/typesetting/tex/advi/default.nix
+++ b/pkgs/tools/typesetting/tex/advi/default.nix
@@ -30,8 +30,7 @@ let
     exec kpsetool -v
   '';
 in
-ocamlPackages.buildDunePackage
-rec {
+ocamlPackages.buildDunePackage rec {
   pname = "advi";
   version = "2.0.0";
 
@@ -56,11 +55,10 @@ rec {
   # TODO: redirect /share/advi/tex/latex to tex output compatible with texlive.combine
   # (requires patching check() in advi-latex-files)
 
-  meta = with lib;
-    {
-      homepage = "http://advi.inria.fr/";
-      description = "Active-DVI is a Unix-platform DVI previewer and a programmable presenter for slides written in LaTeX.";
-      license = licenses.lgpl21Only;
-      maintainers = [ maintainers.xworld21 ];
-    };
+  meta = with lib; {
+    homepage = "http://advi.inria.fr/";
+    description = "Active-DVI is a Unix-platform DVI previewer and a programmable presenter for slides written in LaTeX.";
+    license = licenses.lgpl21Only;
+    maintainers = [ maintainers.xworld21 ];
+  };
 }
