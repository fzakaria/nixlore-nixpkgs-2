From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] qt6.qmake2cmake: move nix file TODO rebase fixup to df416a5117
Date: Sat, 16 Oct 2021 14:45:45 +0000
Message-ID: <141883.patch.382348ae8957@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/382348ae895702ddc1817b6be44688dbc635ffef
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/6.2/default.nix            |  2 +-
 .../libraries/qt-6/modules/qmake2cmake.nix    | 68 -------------------
 .../libraries/qt-6/qmake2cmake.nix            | 68 +++++++++++++++++++
 3 files changed, 69 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qmake2cmake.nix
 create mode 100644 pkgs/development/libraries/qt-6/qmake2cmake.nix

diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
index 3309c219c594..0b3d8a3f4d04 100644
--- a/pkgs/development/libraries/qt-6/6.2/default.nix
+++ b/pkgs/development/libraries/qt-6/6.2/default.nix
@@ -173,7 +173,7 @@ let
         };
       } ../hooks/qmake-hook.sh;
 
-      qmake2cmake = callPackage ../modules/qmake2cmake.nix { inherit srcs; };
+      qmake2cmake = callPackage ../qmake2cmake.nix { inherit srcs; };
 
       wrapQtAppsHook = makeSetupHook {
         deps = [ self.qtbase.dev makeWrapper ]
diff --git a/pkgs/development/libraries/qt-6/modules/qmake2cmake.nix b/pkgs/development/libraries/qt-6/modules/qmake2cmake.nix
deleted file mode 100644
index 6f1e3feefb29..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qmake2cmake.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-/*
-sample use
-nixpkgs/pkgs/tools/misc/qarma-for-qt6/default.nix
-*/
-
-{ python3
-, python3Packages
-, git
-, srcs
-}:
-
-python3Packages.buildPythonPackage rec {
-  pname = "qmake2cmake";
-  inherit (srcs.qtbase) src version;
-  sourceRoot = "qtbase-everywhere-src-${version}/util/cmake";
-
-  propagatedBuildInputs =
-    (with python3Packages; [ pyparsing portalocker sympy pytest ])
-    ++ [ git ];
-
-  patchPhase = ''
-    mv pro2cmake.py ${pname}
-    ln -s ${pname} pro2cmake.py # for tests
-
-    cat >setup.py <<'EOF'
-    #! ${python3.interpreter}
-    from distutils.core import setup
-    setup(
-      name='${pname}',
-      version='${version}',
-      #packages=['distutils', 'distutils.command'],
-      scripts=['${pname}'],
-    )
-    EOF
-
-    # fix: read-only filesystem
-    sed -i 's|cache_path = get_cache_location()|cache_path = "/tmp/${pname}-cache.json"|' condition_simplifier_cache.py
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
-  '';
-
-  # use original name as alias
-  postInstall = ''
-    rm $out/bin/pro2cmake.py
-    ln -s ${pname} $out/bin/pro2cmake.py
-  '';
-
-  meta = with lib; {
-    description = "Convert simple QMake projects to CMake";
-    longDescription = ''
-      This tool can only convert *simple* qmake projects.
-      More complex qmake projects must be converted by hand
-    '';
-    homepage = "https://www.qt.io/";
-    license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ milahu ];
-  };
-}
diff --git a/pkgs/development/libraries/qt-6/qmake2cmake.nix b/pkgs/development/libraries/qt-6/qmake2cmake.nix
new file mode 100644
index 000000000000..6f1e3feefb29
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/qmake2cmake.nix
@@ -0,0 +1,68 @@
+/*
+sample use
+nixpkgs/pkgs/tools/misc/qarma-for-qt6/default.nix
+*/
+
+{ python3
+, python3Packages
+, git
+, srcs
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "qmake2cmake";
+  inherit (srcs.qtbase) src version;
+  sourceRoot = "qtbase-everywhere-src-${version}/util/cmake";
+
+  propagatedBuildInputs =
+    (with python3Packages; [ pyparsing portalocker sympy pytest ])
+    ++ [ git ];
+
+  patchPhase = ''
+    mv pro2cmake.py ${pname}
+    ln -s ${pname} pro2cmake.py # for tests
+
+    cat >setup.py <<'EOF'
+    #! ${python3.interpreter}
+    from distutils.core import setup
+    setup(
+      name='${pname}',
+      version='${version}',
+      #packages=['distutils', 'distutils.command'],
+      scripts=['${pname}'],
+    )
+    EOF
+
+    # fix: read-only filesystem
+    sed -i 's|cache_path = get_cache_location()|cache_path = "/tmp/${pname}-cache.json"|' condition_simplifier_cache.py
+
+    # copy dependencies
+    mkdir -p $out/bin
+    for f in *.py
+    do
+      cp $f $out/bin/
+    done
+    chmod -x $out/bin/*.py
+
+    # fix tests
+    export HOME=/tmp
+  '';
+
+  # use original name as alias
+  postInstall = ''
+    rm $out/bin/pro2cmake.py
+    ln -s ${pname} $out/bin/pro2cmake.py
+  '';
+
+  meta = with lib; {
+    description = "Convert simple QMake projects to CMake";
+    longDescription = ''
+      This tool can only convert *simple* qmake projects.
+      More complex qmake projects must be converted by hand
+    '';
+    homepage = "https://www.qt.io/";
+    license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ milahu ];
+  };
+}
