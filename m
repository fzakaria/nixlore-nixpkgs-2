From: "Kirill A. Korinsky" <kirill@korins.ky>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jprofiler-agent: init at 13.0.2
Date: Sun, 03 Jul 2022 01:03:22 +0000
Message-ID: <179963.patch.54b477a0f606@nixpkgs.nixlore.dev>
In-Reply-To: <179963@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963/commits/54b477a0f60671ed97267a04b2d961fa61be78ce
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also heavy refactored jprofiler port that makes possible to install
the last version for macOS.
---
 .../tools/java/jprofiler/default.nix          | 136 +++++++++++-------
 .../development/tools/java/jprofiler/test.nix |   8 ++
 pkgs/top-level/all-packages.nix               |   3 +
 3 files changed, 93 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/development/tools/java/jprofiler/test.nix

diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
index e6f0232fe681..d171817e3181 100644
--- a/pkgs/development/tools/java/jprofiler/default.nix
+++ b/pkgs/development/tools/java/jprofiler/default.nix
@@ -1,22 +1,72 @@
 { stdenv
 , lib
+, callPackages
 , fetchurl
 , makeWrapper
 , makeDesktopItem
 , copyDesktopItems
-, undmg
+, autoPatchelfHook
+, callPackage
 , jdk
+, libX11
+, musl
+, component ? "ui"
 }:
 
+assert lib.asserts.assertOneOf "component" component [ "agent" "ui" ];
+
 let
-  inherit (stdenv.hostPlatform) system;
-  pname = "jprofiler";
+  version = "13.0.2";
+  downloadVersion = lib.replaceStrings ["."] ["_"] version;
+
+  artefacts = {
+    agent = rec {
+      x86_64-darwin = {
+        url = "https://download-gcdn.ej-technologies.com/jprofiler/jprofiler_agent_macos_${downloadVersion}.tgz";
+        hash = "sha256-GJYDA6aNP+NYARDhQy7hUy5NduRzz1xpdP9FSWk1XMM=";
+      };
+      aarch64-darwin = x86_64-darwin;
+
+      x86_64-linux = {
+        url = "https://download-gcdn.ej-technologies.com/jprofiler/jprofiler_agent_linux-x86_${downloadVersion}.tar.gz";
+        hash = "sha256-kZ2/ScbOCxeXN++RDf14gdPFrZW8oox+xfK/VUFK+mY=";
+      };
+      i686-linux = x86_64-linux;
+      aarch64-linux = {
+        url = "https://download-gcdn.ej-technologies.com/jprofiler/jprofiler_agent_linux-arm_${downloadVersion}.tar.gz";
+        hash = "sha256-VtGAZuuhyrNL0YM5LR5NKfiIcsv10qy5n8cWlxK+IRk=";
+      };
+      armhf-linux = aarch64-linux;
+    };
+
+    ui = rec {
+      x86_64-darwin = {
+        url = "https://download-gcdn.ej-technologies.com/jprofiler/jprofiler_macos_${downloadVersion}.tgz";
+        hash = "sha256-Fc7inWD5LGenkitk4/2/xHZXfaP9shvmkYvpd/BkHNE=";
+      };
+      aarch64-darwin = x86_64-darwin;
+
+      x86_64-linux = {
+        url = "https://download-gcdn.ej-technologies.com/jprofiler/jprofiler_linux_${downloadVersion}.tar.gz";
+        hash = "sha256-x9I7l2ctquCqUymtlQpFXE6+u0Yg773qE6MvAxvCaEE=";
+      };
+      i686-linux = x86_64-linux;
+      aarch64-linux = x86_64-linux;
+      armhf-linux = x86_64-linux;
+    };
+
+    icon = {
+      url = "https://www.ej-technologies.com/assets/content/header-product-jprofiler@2x-24bc4d84bd2a4eb641a5c8531758ff7c.png";
+      hash = "sha256-XUmuqhnNv7mZ3Gb4A0HLSlfiJd5xbCExVsw3hmXHeVE=";
+    };
+  };
 
-  # 11.1.4 is the last version which can be unpacked by undmg
-  # See: https://github.com/matthewbauer/undmg/issues/9
-  version = if stdenv.isLinux then "13.0.2" else "11.1.4";
   nameApp = "JProfiler";
 
+in stdenv.mkDerivation (finalAttrs: rec {
+  pname = "jprofiler";
+  inherit version;
+
   meta = with lib; {
     description = "JProfiler's intuitive UI helps you resolve performance bottlenecks";
     longDescription = ''
@@ -28,18 +78,14 @@ let
     maintainers = with maintainers; [ catap ];
   };
 
-  src = if stdenv.isLinux then fetchurl {
-    url = "https://download-gcdn.ej-technologies.com/jprofiler/jprofiler_linux_${lib.replaceStrings ["."] ["_"]  version}.tar.gz";
-    sha256 = "sha256-x9I7l2ctquCqUymtlQpFXE6+u0Yg773qE6MvAxvCaEE=";
-  } else fetchurl {
-    url = "https://download-gcdn.ej-technologies.com/jprofiler/jprofiler_macos_${lib.replaceStrings ["."] ["_"]  version}.dmg";
-    sha256 = "sha256-WDMGrDsMdY1//WMHgr+/YKSxHWt6A1dD1Pd/MuDOaz8=";
-  };
+  src = fetchurl artefacts.${component}.${stdenv.hostPlatform.system}
+    or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
-  srcIcon = fetchurl {
-    url = "https://www.ej-technologies.com/assets/content/header-product-jprofiler@2x-24bc4d84bd2a4eb641a5c8531758ff7c.png";
-    sha256 = "sha256-XUmuqhnNv7mZ3Gb4A0HLSlfiJd5xbCExVsw3hmXHeVE=";
-  };
+  nativeBuildInputs = [
+    makeWrapper
+  ] ++ lib.optional stdenv.isLinux [ autoPatchelfHook copyDesktopItems ];
+
+  buildInputs = lib.optional stdenv.isLinux [ libX11 musl ];
 
   desktopItems = makeDesktopItem {
     name = pname;
@@ -51,49 +97,31 @@ let
     categories = [ "Development" ];
   };
 
-  linux = stdenv.mkDerivation {
-    inherit pname version src desktopItems;
+  dontStrip = stdenv.isDarwin;
 
-    nativeBuildInputs = [ makeWrapper copyDesktopItems ];
+  installPhase = ''
+    runHook preInstall
 
-    installPhase = ''
-      runHook preInstall
-      cp -r . $out
+    mv $PWD $out
 
-      rm -f $out/bin/updater
-      rm -rf $out/bin/linux-ppc*
-      rm -rf $out/bin/linux-armhf
-      rm -rf $out/bin/linux-musl*
+    for f in $(find $out/bin $out/.install4j -type f -executable); do
+      wrapProgram $f --set JAVA_HOME "${jdk.home}"
+    done
 
-      for f in $(find $out/bin -type f -executable); do
-        wrapProgram $f --set JAVA_HOME "${jdk.home}"
-      done
-
-      install -Dm644 "${srcIcon}" \
+    ${lib.optionalString (component == "ui") ''
+      install -Dm644 "${fetchurl artefacts.icon}" \
         "$out/share/icons/hicolor/scalable/apps/jprofiler.png"
-      runHook postInstall
-    '';
-
-    meta = meta // { platforms = lib.platforms.linux; };
-  };
 
-  darwin = stdenv.mkDerivation {
-    inherit pname version src;
+      '' + lib.optionalString stdenv.isDarwin ''
+        mkdir -p $out/Applications
+        ln -s $out/bin/${pname}.app $out/Applications/${nameApp}.app
+        ln -s ${jdk.home} $out/.install4j/jre
+      '';
 
-    # Archive extraction via undmg fails for this particular version.
-    nativeBuildInputs = [ makeWrapper undmg ];
-
-    sourceRoot = "${nameApp}.app";
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out/{Applications/${nameApp}.app,bin}
-      cp -R . $out/Applications/${nameApp}.app
-      makeWrapper $out/Applications/${nameApp}.app/Contents/MacOS/JavaApplicationStub $out/bin/${pname}
-      runHook postInstall
-    '';
+    runHook postInstall
+  '';
 
-    meta = meta // { platforms = lib.platforms.darwin; };
+  passthru.tests.run = callPackage ./test.nix {
+    jprofiler = finalAttrs.finalPackage;
   };
-in
-if stdenv.isDarwin then darwin else linux
+})
diff --git a/pkgs/development/tools/java/jprofiler/test.nix b/pkgs/development/tools/java/jprofiler/test.nix
new file mode 100644
index 000000000000..53583b89336b
--- /dev/null
+++ b/pkgs/development/tools/java/jprofiler/test.nix
@@ -0,0 +1,8 @@
+{ runCommand, jprofiler }:
+
+runCommand "jprofiler-test-run" {
+  nativeBuildInputs = [ jprofiler ];
+} ''
+  diff -U3 --color=auto <((jpcontroller -n -f /dev/null 2>&1 || true) | head -n 1 ) <(echo 'No profiled JVMs found.')
+  touch $out
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab743a3ff934..7b255ca0b16d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16881,6 +16881,9 @@ with pkgs;
   jprofiler = callPackage ../development/tools/java/jprofiler {
     jdk = jdk11;
   };
+  jprofiler-agent = jprofiler.override {
+    component = "agent";
+  };
 
   jhiccup = callPackage ../development/tools/java/jhiccup { };
 
