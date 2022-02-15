From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathjax: init at 3.2.0
Date: Tue, 15 Feb 2022 18:10:37 +0000
Message-ID: <160194.patch.3b91ad18f605@nixpkgs.nixlore.dev>
In-Reply-To: <160194@nixpkgs.nixlore.dev>
References: <160194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160194/commits/3b91ad18f605f0d4a9aeb3fcb28f9a5e35c8a495
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/mathjax/default.nix   | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/misc/mathjax/default.nix

diff --git a/pkgs/misc/mathjax/default.nix b/pkgs/misc/mathjax/default.nix
new file mode 100644
index 000000000000..82eb791e4760
--- /dev/null
+++ b/pkgs/misc/mathjax/default.nix
@@ -0,0 +1,25 @@
+{ lib, stdenvNoCC, fetchFromGitHub }:
+
+stdenvNoCC.mkDerivation rec{
+  pname = "mathjax";
+  version = "3.2.0";
+  src = fetchFromGitHub {
+    rev = version;
+    owner = pname;
+    repo = "MathJax";
+    hash = "sha256-sFWdSVktoDBiOgvWv8fZol2GGXbORjf6ieNmd5u/o0g=";
+  };
+
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out/share
+    mv es5 $out/share/$pname
+  '';
+
+  meta = with lib; {
+    description = "Beautiful and accessible math in all browsers";
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = [ maintainers.pasqui23 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bfb94ef5bd9e..708730ef71cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22296,6 +22296,8 @@ with pkgs;
 
   lightum = callPackage ../os-specific/linux/lightum { };
 
+  mathjax = callPackage ../misc/mathjax { };
+
   ebtables = callPackage ../os-specific/linux/ebtables { };
 
   error-inject = callPackages ../os-specific/linux/error-inject { };
