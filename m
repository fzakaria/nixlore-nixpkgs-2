From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/42] emacsPackages: fix src usage
Date: Mon, 03 Jan 2022 20:16:37 +0000
Message-ID: <153386.patch.7646117150b4@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386/commits/7646117150b4e6e72d85915eaad4e74205482dbc
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/melpa-packages.nix        | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 11fd42c3908b..d3defc9882fc 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -180,13 +180,13 @@ let
           buildInputs = old.buildInputs ++ [ pkgs.sqlite ];
 
           postBuild = ''
-            cd ${src.name}/sqlite
+            cd ${old.src.name}/sqlite
             make
             cd -
           '';
 
           postInstall = ''
-            install -m=755 -D ${src.name}/sqlite/emacsql-sqlite \
+            install -m=755 -D ${old.src.name}/sqlite/emacsql-sqlite \
               $out/share/emacs/site-lisp/elpa/emacsql-sqlite-${old.version}/sqlite/emacsql-sqlite
           '';
 
@@ -262,7 +262,7 @@ let
             cd ..
           '';
           checkPhase = ''
-            cd ${src.name}/server
+            cd ${old.src.name}/server
             make check
             cd ../..
           '';
@@ -297,7 +297,7 @@ let
           postInstall = ''
             outd=$(echo $out/share/emacs/site-lisp/elpa/libgit-**)
             mkdir $outd/build
-            install -m444 -t $outd/build ./${src.name}/src/libegit2.so
+            install -m444 -t $outd/build ./${attrs.src.name}/src/libegit2.so
             rm -r $outd/src $outd/Makefile $outd/CMakeLists.txt
           '';
         });
@@ -414,14 +414,14 @@ let
           '';
 
           postBuild = ''
-            cd ${src.name}/server
+            cd ${old.src.name}/server
             make
             cd -
           '';
 
           postInstall = ''
             mkdir -p $out/bin
-            install -m755 -Dt $out/bin ./${src.name}/server/telega-server
+            install -m755 -Dt $out/bin ./${old.src.name}/server/telega-server
           '';
         });
 
@@ -527,7 +527,7 @@ let
           # we need the proper out directory to exist, so we do this in the
           # postInstall instead of postBuild
           postInstall = ''
-            pushd ${src.name}/build >/dev/null
+            pushd ${old.src.name}/build >/dev/null
             make
             install -m444 -t $out/share/emacs/site-lisp/elpa/vterm-** ../*.so
             popd > /dev/null
