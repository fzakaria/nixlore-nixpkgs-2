From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/25] debug: qtcreator/default.nix: remove optional inputs
Date: Fri, 02 Sep 2022 20:01:25 +0000
Message-ID: <189504.patch.f7bb646cc311@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/f7bb646cc3119430fe3214b6e7652be63befe1a3
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qtcreator/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index b483149a20cd..d91a452cf4e0 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -44,14 +44,17 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-      qtbase qt5compat qtdeclarative qtquick3d qtquicktimeline qtserialport
-      qtsvg qttools elfutils.dev rustc-demangle
+      qtbase qt5compat
+      #qtdeclarative qtquick3d qtquicktimeline qtserialport
+      #qtsvg qttools elfutils.dev rustc-demangle
       #qtwebengine
     ] ++
     optionals withClangPlugins [
+      /*
       llvmPackages.libclang
       llvmPackages.clang-unwrapped
       llvmPackages.llvm
+      */
     ];
 
   nativeBuildInputs = [
@@ -68,13 +71,13 @@ stdenv.mkDerivation rec {
     cp ${./src/qt-creator-opensource-src-8.0.1/src/plugins/welcome/welcomeplugin.cpp} src/plugins/welcome/welcomeplugin.cpp
   '';
 
-  buildFlags = optional withDocumentation "docs";
+  #buildFlags = optional withDocumentation "docs";
 
   cmakeBuildType = "Debug";
 
-  installFlags = [ "INSTALL_ROOT=$(out)" ] ++ optional withDocumentation "install_docs";
+  #installFlags = [ "INSTALL_ROOT=$(out)" ] ++ optional withDocumentation "install_docs";
 
-  qtWrapperArgs = [ "--set-default PERFPROFILER_PARSER_FILEPATH ${lib.getBin perf}/bin" ];
+  #qtWrapperArgs = [ "--set-default PERFPROFILER_PARSER_FILEPATH ${lib.getBin perf}/bin" ];
 
   postInstall = ''
     substituteInPlace $out/share/applications/org.qt-project.qtcreator.desktop \
