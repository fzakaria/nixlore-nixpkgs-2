From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] excelcompare: init at 0.7.0
Date: Sun, 27 Aug 2023 04:43:29 +0000
Message-ID: <251712.patch.32772effaa50@nixpkgs.nixlore.dev>
In-Reply-To: <251712@nixpkgs.nixlore.dev>
References: <251712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251712/commits/32772effaa50d718ceff1b5e18cb4d58e161f93f
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/excelcompare/default.nix           | 107 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 109 insertions(+)
 create mode 100644 pkgs/applications/office/excelcompare/default.nix

diff --git a/pkgs/applications/office/excelcompare/default.nix b/pkgs/applications/office/excelcompare/default.nix
new file mode 100644
index 0000000000000..dd746570ff602
--- /dev/null
+++ b/pkgs/applications/office/excelcompare/default.nix
@@ -0,0 +1,107 @@
+{ stdenv
+, fetchFromGitHub
+, gradle
+, jdk
+, jre
+, lib
+, makeWrapper
+, perl
+, unzip
+, writeText
+}:
+
+let
+  pname = "excelcompare";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "na-ka-na";
+    repo = "ExcelCompare";
+    rev = version;
+    hash = "sha256-kpKh2aSEHb5+WY12Ky/CsfUVI4pUf/7R1evZWwUsRSM=";
+  };
+
+  deps = stdenv.mkDerivation {
+    name = "${pname}-deps";
+    inherit src;
+
+    nativeBuildInputs = [ gradle jdk perl ];
+
+    buildPhase = ''
+      export GRADLE_USER_HOME=$(mktemp -d);
+      gradle --no-daemon build
+    '';
+
+    # Mavenize dependency paths
+    # e.g. org.codehaus.groovy/groovy/2.4.0/{hash}/groovy-2.4.0.jar -> org/codehaus/groovy/groovy/2.4.0/groovy-2.4.0.jar
+    installPhase = ''
+      find "$GRADLE_USER_HOME/caches/modules-2" -type f -regex '.*\.\(jar\|pom\)' \
+        | perl -pe 's#(.*/([^/]+)/([^/]+)/([^/]+)/[0-9a-f]{30,40}/([^/\s]+))$# ($x = $2) =~ tr|\.|/|; "install -Dm444 $1 \$out/$x/$3/$4/$5" #e' \
+        | sh
+    '';
+
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+    outputHash = "sha256-dX2uk2OGXi9JxFmCw7u/iYG6LDE3KIjK7yA/0Ako/0o=";
+  };
+
+  # Point to our local deps repo
+  gradleInit = writeText "init.gradle" ''
+    logger.lifecycle 'Replacing Maven repositories with ${deps}...'
+
+    gradle.projectsLoaded {
+      rootProject.allprojects {
+        buildscript {
+          repositories {
+            clear()
+            maven { url '${deps}' }
+          }
+        }
+        repositories {
+          clear()
+          maven { url '${deps}' }
+        }
+      }
+    }
+  '';
+
+in
+stdenv.mkDerivation {
+  inherit pname version src;
+
+  nativeBuildInputs = [ jdk gradle makeWrapper unzip ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    export GRADLE_USER_HOME=$(mktemp -d)
+    gradle --offline --no-daemon --info --init-script ${gradleInit} build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib}
+
+    # unzip the distribution since the dependencies are missing in the build/lib folder
+    unzip -j build/distributions/ExcelCompare-${version}.zip 'ExcelCompare-${version}/lib/*' -d $out/lib
+
+    jarfiles=$(find $out/lib -name '*.jar' -printf '%p:')
+
+    makeWrapper ${jre}/bin/java $out/bin/excel_cmp \
+      --add-flags "-cp $jarfiles" \
+      --add-flags "com.ka.spreadsheet.diff.SpreadSheetDiffer"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Command line tool for diffing Excel Workbooks";
+    homepage = "https://github.com/na-ka-na/ExcelCompare";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ elohmeier ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd3e72b3bd4ab..598b668a136a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5230,6 +5230,8 @@ with pkgs;
 
   eternal-terminal = callPackage ../tools/networking/eternal-terminal { };
 
+  excelcompare = callPackage ../applications/office/excelcompare { };
+
   extism-cli = callPackage ../development/tools/extism-cli { };
 
   extrude = callPackage ../tools/security/extrude { };
