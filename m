From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fast-export: use checkInputs, other small cleanups
Date: Mon, 01 Aug 2022 18:50:16 +0000
Message-ID: <184618.patch.c24c90895dad@nixpkgs.nixlore.dev>
In-Reply-To: <184618@nixpkgs.nixlore.dev>
References: <184618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184618/commits/c24c90895dade40ebdfc1d237baa8ae63d621e86
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/fast-export/default.nix     | 30 +++++++++++--------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/fast-export/default.nix b/pkgs/applications/version-management/git-and-tools/fast-export/default.nix
index b3613c8ff481..02635381f080 100644
--- a/pkgs/applications/version-management/git-and-tools/fast-export/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/fast-export/default.nix
@@ -1,4 +1,4 @@
-{lib, stdenv, fetchFromGitHub, git, mercurial, makeWrapper}:
+{ lib, stdenv, fetchFromGitHub, git, mercurial, makeWrapper }:
 
 stdenv.mkDerivation rec {
   pname = "fast-export";
@@ -12,24 +12,28 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [mercurial.python mercurial];
+  buildInputs = [ mercurial.python mercurial ];
+
+  checkInputs = [
+    git
+    mercurial
+  ];
 
   installPhase = ''
-    binPath=$out/bin
-    libexecPath=$out/libexec/${pname}
+    libexecPath=$out/libexec/fast-export
     sitepackagesPath=$out/${mercurial.python.sitePackages}
-    mkdir -p $binPath $libexecPath $sitepackagesPath
+    mkdir -p $out/bin $libexecPath $sitepackagesPath
 
     # Patch shell scripts so they can execute the Python scripts
     sed -i "s|ROOT=.*|ROOT=$libexecPath|" *.sh
 
-    mv hg-fast-export.sh hg-reset.sh $binPath
+    mv hg-fast-export.sh hg-reset.sh $out/bin
     mv hg-fast-export.py hg-reset.py $libexecPath
     mv hg2git.py pluginloader plugins $sitepackagesPath
 
     for script in $out/bin/*.sh; do
       wrapProgram $script \
-        --prefix PATH : "${git}/bin":"${mercurial.python}/bin":$libexec \
+        --prefix PATH : "${lib.makeBinPath [ git ]mercurial.python }:$libexec \
         --prefix PYTHONPATH : "${mercurial}/${mercurial.python.sitePackages}":$sitepackagesPath
     done
   '';
@@ -40,19 +44,19 @@ stdenv.mkDerivation rec {
   installCheckPhase = ''
     mkdir repo-hg
     pushd repo-hg
-    ${mercurial}/bin/hg init
+    hg init
     echo foo > bar
-    ${mercurial}/bin/hg add bar
-    ${mercurial}/bin/hg commit --message "baz"
+    hg add bar
+    hg commit --message "baz"
     popd
 
     mkdir repo-git
     pushd repo-git
-    ${git}/bin/git init
-    ${git}/bin/git config core.ignoreCase false  # for darwin
+    git init
+    git config core.ignoreCase false  # for darwin
     $out/bin/hg-fast-export.sh -r ../repo-hg/ --hg-hash
     for s in "foo" "bar" "baz" ; do
-      (${git}/bin/git show | grep $s > /dev/null) && echo $s found
+      (git show | grep $s > /dev/null) && echo $s found
     done
     popd
   '';
