From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] qt6.qmake2cmake: init at 6.2.1, aka pro2cmake.py
Date: Sat, 16 Oct 2021 14:45:43 +0000
Message-ID: <141883.patch.72e8a370e72f@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/72e8a370e72fe70e797f062edf8647fb155e921e
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/6.2/default.nix            |  2 +
 .../libraries/qt-6/modules/qmake2cmake.nix    | 68 +++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qmake2cmake.nix

diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
index ca2936d3bb19..3309c219c594 100644
--- a/pkgs/development/libraries/qt-6/6.2/default.nix
+++ b/pkgs/development/libraries/qt-6/6.2/default.nix
@@ -173,6 +173,8 @@ let
         };
       } ../hooks/qmake-hook.sh;
 
+      qmake2cmake = callPackage ../modules/qmake2cmake.nix { inherit srcs; };
+
       wrapQtAppsHook = makeSetupHook {
         deps = [ self.qtbase.dev makeWrapper ]
           ++ lib.optional stdenv.isLinux self.qtwayland.dev;
diff --git a/pkgs/development/libraries/qt-6/modules/qmake2cmake.nix b/pkgs/development/libraries/qt-6/modules/qmake2cmake.nix
new file mode 100644
index 000000000000..6f1e3feefb29
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qmake2cmake.nix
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
