From: "Louis Tim Larsen" <louis@louis.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wip
Date: Wed, 05 Aug 2020 20:21:45 +0000
Message-ID: <94753.patch.71217759a101@nixpkgs.nixlore.dev>
In-Reply-To: <94753@nixpkgs.nixlore.dev>
References: <94753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94753/commits/71217759a101faeaf09bc58b5aa9fe0a2df8a1a8
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/libreoffice/plugins.nix            | 27 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  5 +++-
 2 files changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/plugins.nix b/pkgs/applications/office/libreoffice/plugins.nix
index 7d044e83b24b..9cbdb042f834 100644
--- a/pkgs/applications/office/libreoffice/plugins.nix
+++ b/pkgs/applications/office/libreoffice/plugins.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, ruby.devEnv, zip }:
+{ stdenv, fetchFromGitHub, ruby, zip }:
 
 stdenv.mkDerivation rec {
   pname = "libreoffice-impress-templates";
@@ -8,22 +8,27 @@ stdenv.mkDerivation rec {
     owner = "dohliam";
     repo = "libreoffice-impress-templates";
     rev = "v${version}";
-    sha256 = "1kgxzm70rn071w6w7jjbasyvpf6jxsldl6c1gszdp1fzhv15qj0p";
+    sha256 = "0vird1fapcvimw7fa7dj08bqsmjzp5r2zczhnk4n5g9xc724azvk";
   };
 
-  nativeBuildInputs = [ ruby, zip ];
+  nativeBuildInputs = [ ruby zip ];
 
   patchPhase = ''
     patchShebangs scripts/repack_otp.rb
-  ''
+  '';
 
   installPhase = ''
-    EXCLUDE_DEFAULTS=/beehive/|/blue-curve/|/classy-red/|/clean-inspiration/|/dna/|/focus/|/impress/|/lights/|/nature-illustration/|/metropolis/|/pencil/|/piano/|/portfolio/|/progress/
-    TEMPLATES=($(ls -d1 */*/ | grep -Ev "$EXCLUDE_DEFAULTS"))
-    ./scripts/repack_otp.rb ${TEMPLATES[@]}
-    mkdir -p $out/share/template/common/presnt
-    install -vDm755 */*.otp $out/share/template/common/presnt/
-  '';
+#    EXCLUDE_DEFAULTS=/beehive/|/blue-curve/|/classy-red/|/clean-inspiration/|/dna/|/focus/|/impress/|/lights/|/nature-illustration/|/metropolis/|/pencil/|/piano/|/portfolio/|/progress/
+#    TEMPLATES=(''$(ls -d1 */*/ | grep -Ev ''$EXCLUDE_DEFAULTS))
+#    for i in ''$(find -mindepth 2 -maxdepth 2 ! -name material-simple -type d;find user-contrib -mindepth 2 -maxdepth 2 -type d); do
+#      zip -r ''$(basename $i).otp $i
+#    done
+#    find -mindepth 2 -maxdepth 2 ! -name material-simple -type d -exec echo zip -r ''$(echo {}|basename).otp {} \;
+#    find user-contrib -mindepth 2 -maxdepth 2 -type d -exec echo zip -r ''$(echo {}.otp {} \;
+    find -mindepth 2 -maxdepth 2 ! -name material-simple -type d -exec VAR={} echo $VAR \;
+    mkdir -p $out/share/template/common/presnt/
+    install -vDm755 *.otp $out/share/template/common/presnt/    
+ '';
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/dohliam/libreoffice-impress-templates";
@@ -33,5 +38,5 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ louisdk1 ];
   };
 
-};
+}
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04647440759e..1f47b6192971 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24791,7 +24791,10 @@ in
   librecad = libsForQt514.callPackage ../applications/misc/librecad { };
 
   libreoffice = hiPrio libreoffice-still;
-  libreoffice-unwrapped = libreoffice.libreoffice;
+  
+  libreoffice-impress-templates = callPackage ../applications/office/libreoffice/plugins.nix { };
+  
+libreoffice-unwrapped = libreoffice.libreoffice;
 
   libreoffice-args = {
     inherit (perlPackages) ArchiveZip IOCompress;
