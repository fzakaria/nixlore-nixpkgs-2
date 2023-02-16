From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.shiboken6: init at 6.4.2
Date: Thu, 16 Feb 2023 15:04:40 +0000
Message-ID: <216651.patch.7e7933867cd7@nixpkgs.nixlore.dev>
In-Reply-To: <216651@nixpkgs.nixlore.dev>
References: <216651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216651/commits/7e7933867cd79c31541ac28c9f40f2d93912d81e
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-use-llvm-config-includedir.patch     | 25 ++++++
 .../0002-fix-include-qt-headers.patch         | 80 +++++++++++++++++++
 .../python-modules/shiboken6/default.nix      | 73 +++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 4 files changed, 182 insertions(+)
 create mode 100644 pkgs/development/python-modules/shiboken6/0001-use-llvm-config-includedir.patch
 create mode 100644 pkgs/development/python-modules/shiboken6/0002-fix-include-qt-headers.patch
 create mode 100644 pkgs/development/python-modules/shiboken6/default.nix

diff --git a/pkgs/development/python-modules/shiboken6/0001-use-llvm-config-includedir.patch b/pkgs/development/python-modules/shiboken6/0001-use-llvm-config-includedir.patch
new file mode 100644
index 000000000000..8163a99145d4
--- /dev/null
+++ b/pkgs/development/python-modules/shiboken6/0001-use-llvm-config-includedir.patch
@@ -0,0 +1,25 @@
+--- a/sources/shiboken6/ApiExtractor/clangparser/compilersupport.cpp
++++ b/sources/shiboken6/ApiExtractor/clangparser/compilersupport.cpp
+@@ -290,6 +290,20 @@ static QString findClangBuiltInIncludesDir()
+         if (!candidate.isEmpty())
+             return candidate + QStringLiteral("/include");
+     }
++
++    // llvm-config --includedir
++    const QString llvmConfig =
++        QStandardPaths::findExecutable(u"llvm-config"_s);
++    if (!llvmConfig.isEmpty()) {
++        QByteArray stdOut;
++        if (runProcess(llvmConfig, QStringList{u"--includedir"_s}, &stdOut)) {
++            const QString path = QFile::decodeName(stdOut.trimmed());
++            if (QFileInfo::exists(path))
++                return path;
++            qWarning("%s: %s as returned by llvm-config does not exist.", __FUNCTION__, qPrintable(path));
++        }
++    }
++
+     return QString();
+ }
+ 
+-- 
+2.39.0
diff --git a/pkgs/development/python-modules/shiboken6/0002-fix-include-qt-headers.patch b/pkgs/development/python-modules/shiboken6/0002-fix-include-qt-headers.patch
new file mode 100644
index 000000000000..a6c50d7c43cf
--- /dev/null
+++ b/pkgs/development/python-modules/shiboken6/0002-fix-include-qt-headers.patch
@@ -0,0 +1,80 @@
+--- a/sources/shiboken6/ApiExtractor/clangparser/compilersupport.cpp
++++ b/sources/shiboken6/ApiExtractor/clangparser/compilersupport.cpp
+@@ -16,6 +16,7 @@
+ #include <QtCore/QStandardPaths>
+ #include <QtCore/QStringList>
+ #include <QtCore/QVersionNumber>
++#include <QtCore/QRegularExpression>
+ 
+ #include <clang-c/Index.h>
+ 
+@@ -341,6 +342,13 @@ QByteArrayList emulatedCompilerOptions()
+ {
+     QByteArrayList result;
+     HeaderPaths headerPaths;
++
++    bool isNixDebug = qgetenv("NIX_DEBUG").toInt() > 0;
++    // examples:
++    // /nix/store/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx-qtsensors-6.4.2-dev/include
++    // /nix/store/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx-qtbase-6.4.2-dev/include
++    QRegularExpression qtHeaderRegex(uR"(/[0-9a-z]{32}-qt[a-z0-9]+-)"_s);
++
+     switch (compiler()) {
+     case Compiler::Msvc:
+         result.append(QByteArrayLiteral("-fms-compatibility-version=19.26.28806"));
+@@ -352,9 +360,30 @@ QByteArrayList emulatedCompilerOptions()
+             appendClangBuiltinIncludes(&headerPaths);
+         break;
+     case Compiler::Clang:
+-        headerPaths.append(gppInternalIncludePaths(compilerFromCMake(u"clang++"_s)));
++    // fix: error: cannot jump from switch statement to this case label: case Compiler::Gpp
++    // note: jump bypasses variable initialization: const HeaderPaths clangPaths =
++    {
++        //headerPaths.append(gppInternalIncludePaths(compilerFromCMake(u"clang++"_s)));
++        // fix: qt.shiboken: x is specified in typesystem, but not defined. This could potentially lead to compilation errors.
++        // PySide requires that Qt headers are not -isystem
++        // https://bugreports.qt.io/browse/PYSIDE-787
++        const HeaderPaths clangPaths = gppInternalIncludePaths(compilerFromCMake(u"clang++"_qs));
++        for (const HeaderPath &h : clangPaths) {
++            auto match = qtHeaderRegex.match(QString::fromUtf8(h.path));
++            if (!match.hasMatch()) {
++                if (isNixDebug)
++                    qDebug() << "shiboken compilersupport.cpp: found non-qt header: " << h.path;
++                // add using -isystem
++                headerPaths.append(h);
++            } else {
++                if (isNixDebug)
++                    qDebug() << "shiboken compilersupport.cpp: found qt header: " << h.path;
++                headerPaths.append({h.path, HeaderType::Standard});
++            }
++        }
+         result.append(noStandardIncludeOption());
+         break;
++    }
+     case Compiler::Gpp:
+         if (needsClangBuiltinIncludes())
+             appendClangBuiltinIncludes(&headerPaths);
+@@ -363,8 +392,20 @@ QByteArrayList emulatedCompilerOptions()
+         // <type_traits> etc (g++ 11.3).
+         const HeaderPaths gppPaths = gppInternalIncludePaths(compilerFromCMake(u"g++"_qs));
+         for (const HeaderPath &h : gppPaths) {
+-            if (h.path.contains("c++") || h.path.contains("sysroot"))
++            // fix: qt.shiboken: x is specified in typesystem, but not defined. This could potentially lead to compilation errors.
++            // PySide requires that Qt headers are not -isystem
++            // https://bugreports.qt.io/browse/PYSIDE-787
++            auto match = qtHeaderRegex.match(QString::fromUtf8(h.path));
++            if (!match.hasMatch()) {
++                if (isNixDebug)
++                    qDebug() << "shiboken compilersupport.cpp: found non-qt header: " << h.path;
++                // add using -isystem
+                 headerPaths.append(h);
++            } else {
++                if (isNixDebug)
++                    qDebug() << "shiboken compilersupport.cpp: found qt header: " << h.path;
++                headerPaths.append({h.path, HeaderType::Standard});
++            }
+         }
+         break;
+     }
+-- 
+2.39.0
diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
new file mode 100644
index 000000000000..37e277deade9
--- /dev/null
+++ b/pkgs/development/python-modules/shiboken6/default.nix
@@ -0,0 +1,73 @@
+{ lib
+, fetchurl
+, llvmPackages
+, python
+, qt6
+, cmake
+, stdenv
+, libxcrypt
+}:
+
+llvmPackages.stdenv.mkDerivation rec {
+  pname = "shiboken6";
+
+  version = "6.4.2";
+
+  src = fetchurl {
+    # https://download.qt.io/official_releases/QtForPython/shiboken6/
+    url = "https://download.qt.io/official_releases/QtForPython/shiboken6/PySide6-${version}-src/pyside-setup-opensource-src-${version}.tar.xz";
+    sha256 = "sha256-HsnQk2My79IpZQzxD+02yt3f96YToupuiX3k1QTBtQU=";
+  };
+
+  patches = [
+    ./0001-use-llvm-config-includedir.patch
+    ./0002-fix-include-qt-headers.patch
+  ];
+
+  postPatch = ''
+    cd sources/${pname}
+  '';
+
+  postBuild = ''
+    echo fixing RPATH of Shiboken.abi3.so
+    set -x
+    ldd Shiboken.abi3.so
+    patchelf Shiboken.abi3.so --print-rpath | tr : $'\n'
+    # fix: bad RPATH: Shiboken.abi3.so is linked to libshiboken6.abi3.so.6.4 in build tree
+    # not fixed by autoPatchelfHook
+    # https://bugreports.qt.io/browse/PYSIDE-2233
+    patchelf Shiboken.abi3.so --shrink-rpath --allowed-rpath-prefixes $NIX_STORE
+    patchelf Shiboken.abi3.so --add-rpath $out/lib
+    set +x
+  '';
+
+  cmakeFlags = [
+    "-DBUILD_TESTS=OFF"
+  ];
+
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    llvmPackages.llvm
+    llvmPackages.libclang
+    python
+    qt6.qtbase
+  ] ++ (lib.optionals (python.pythonOlder "3.9") [
+    # see similar issue: 202262
+    # libxcrypt is required for crypt.h for building older python modules
+    libxcrypt
+  ]);
+
+  meta = with lib; {
+    description = "Generator for the pyside6 Qt bindings";
+    license = with licenses; [ gpl2 lgpl21 ];
+    homepage = "https://wiki.qt.io/Qt_for_Python";
+    maintainers = with maintainers; [ milahu ];
+    # TODO test
+    #broken = stdenv.isDarwin;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6af3091cf24..c5dec94d17ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10428,6 +10428,10 @@ self: super: with self; {
     inherit (pkgs) cmake llvmPackages qt5;
   });
 
+  shiboken6 = toPythonModule (callPackage ../development/python-modules/shiboken6 {
+    inherit (pkgs) cmake llvmPackages qt6;
+  });
+
   shippai = callPackage ../development/python-modules/shippai { };
 
   shiv = callPackage ../development/python-modules/shiv { };
