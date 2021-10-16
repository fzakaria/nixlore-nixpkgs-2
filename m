From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] qt6.qmake2cmake: clean nix TODO rebase fixup to df416a5117
Date: Sat, 16 Oct 2021 14:45:48 +0000
Message-ID: <141883.patch.38c208668042@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/38c208668042e3cedd2c273257cf6e90eaee8895
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/qmake2cmake.nix            | 23 +++++--------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/qmake2cmake.nix b/pkgs/development/libraries/qt-6/qmake2cmake.nix
index 6566f7d36e56..dbb1e1e79920 100644
--- a/pkgs/development/libraries/qt-6/qmake2cmake.nix
+++ b/pkgs/development/libraries/qt-6/qmake2cmake.nix
@@ -22,8 +22,8 @@ python3Packages.buildPythonPackage rec {
   checkInputs = with python3Packages; [ pytest ];
 
   patchPhase = ''
-    mv pro2cmake.py ${pname}
-    ln -s ${pname} pro2cmake.py # for tests
+    mv pro2cmake.py ${pname} # rename
+    ln -s ${pname} pro2cmake.py # alias
 
     cat >setup.py <<'EOF'
     #! ${python3.interpreter}
@@ -31,30 +31,19 @@ python3Packages.buildPythonPackage rec {
     setup(
       name='${pname}',
       version='${version}',
-      #packages=['distutils', 'distutils.command'],
       scripts=['${pname}'],
     )
     EOF
 
     # fix: read-only filesystem
     sed -i 's|cache_path = get_cache_location()|cache_path = "/tmp/${pname}-cache.json"|' condition_simplifier_cache.py
-
-    # copy dependencies
-    mkdir -p $out/bin
-    for f in *.py
-    do
-      cp $f $out/bin/
-    done
-    chmod -x $out/bin/*.py
-
-    # fix tests
-    export HOME=/tmp
   '';
 
-  # use original name as alias
+  # copy dependencies
   postInstall = ''
-    rm $out/bin/pro2cmake.py
-    ln -s ${pname} $out/bin/pro2cmake.py
+    chmod -x *.py
+    cp -a *.py $out/bin/
+    rm $out/bin/setup.py
   '';
 
   meta = with lib; {
