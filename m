From: "Louis Tim Larsen" <louis@louis.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libreoffice-impress-templates: init at 2.2
Date: Wed, 05 Aug 2020 20:21:46 +0000
Message-ID: <94753.patch.8c04023b88fe@nixpkgs.nixlore.dev>
In-Reply-To: <94753@nixpkgs.nixlore.dev>
References: <94753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94753/commits/8c04023b88fe9572a23dc246cb669b8fc1ba119f
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/plugins.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/plugins.nix b/pkgs/applications/office/libreoffice/plugins.nix
index 9cbdb042f834..cd414404c2e0 100644
--- a/pkgs/applications/office/libreoffice/plugins.nix
+++ b/pkgs/applications/office/libreoffice/plugins.nix
@@ -20,14 +20,18 @@ stdenv.mkDerivation rec {
   installPhase = ''
 #    EXCLUDE_DEFAULTS=/beehive/|/blue-curve/|/classy-red/|/clean-inspiration/|/dna/|/focus/|/impress/|/lights/|/nature-illustration/|/metropolis/|/pencil/|/piano/|/portfolio/|/progress/
 #    TEMPLATES=(''$(ls -d1 */*/ | grep -Ev ''$EXCLUDE_DEFAULTS))
-#    for i in ''$(find -mindepth 2 -maxdepth 2 ! -name material-simple -type d;find user-contrib -mindepth 2 -maxdepth 2 -type d); do
-#      zip -r ''$(basename $i).otp $i
-#    done
+    for i in ''$(find -mindepth 2 -maxdepth 2 ! -name material-simple -type d;find user-contrib -mindepth 2 -maxdepth 2 -type d); do
+      zip -r ''$(basename $i).otp $i
+    done
 #    find -mindepth 2 -maxdepth 2 ! -name material-simple -type d -exec echo zip -r ''$(echo {}|basename).otp {} \;
 #    find user-contrib -mindepth 2 -maxdepth 2 -type d -exec echo zip -r ''$(echo {}.otp {} \;
-    find -mindepth 2 -maxdepth 2 ! -name material-simple -type d -exec VAR={} echo $VAR \;
-    mkdir -p $out/share/template/common/presnt/
-    install -vDm755 *.otp $out/share/template/common/presnt/    
+#    find -mindepth 2 -maxdepth 2 ! -name material-simple -type d -exec VAR={} echo $VAR \;
+#    mkdir -p $out/share/libreoffice-impress-templates/template/common/presnt/
+#    install -vDm755 *.otp $out/share/libreoffice-impress-templates/template/common/presnt/    
+#    mkdir -p $out/share/libreoffice/template/common/presnt/
+#    install -vDm755 *.otp $out/share/libreoffice/template/common/presnt/
+    mkdir -p $out/lib/libreoffice/share/template/common/presnt/
+    install -vDm755 *.otp $out/lib/libreoffice/share/template/common/presnt/
  '';
 
   meta = with stdenv.lib; {
