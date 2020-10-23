From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonar-scanner-bin: rename to sonar-scanner-cli, 3.3.0.1492 -> 4.5.0.2216
Date: Fri, 23 Oct 2020 13:33:09 +0000
Message-ID: <101465.patch.77fe740a5b6f@nixpkgs.nixlore.dev>
In-Reply-To: <101465@nixpkgs.nixlore.dev>
References: <101465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101465/commits/77fe740a5b6f59c09447d0e7dbb92e3022ec48fd
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also fix up meta info
---
 .../security/sonar-scanner-bin/default.nix    | 47 -------------------
 .../security/sonar-scanner-cli/default.nix    | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 48 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/tools/security/sonar-scanner-bin/default.nix
 create mode 100644 pkgs/tools/security/sonar-scanner-cli/default.nix

diff --git a/pkgs/tools/security/sonar-scanner-bin/default.nix b/pkgs/tools/security/sonar-scanner-bin/default.nix
deleted file mode 100644
index ea54ebf0ec13..000000000000
--- a/pkgs/tools/security/sonar-scanner-bin/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ stdenv, lib, fetchurl, unzip, jre }:
-
-let
-
-  version = "3.3.0.1492";
-
-  sonarScannerArchPackage = {
-    "x86_64-linux" = {
-      url = "https://binaries.sonarsource.com/Distribution/sonar-scanner-cli/sonar-scanner-cli-${version}-linux.zip";
-      sha256 = "1vn22d1i14440wlym0kxzbmjlxd9x9b0wc2ifm8fwig1xvnwpjwd";
-    };
-    "x86_64-darwin" = {
-      url = "https://binaries.sonarsource.com/Distribution/sonar-scanner-cli/sonar-scanner-cli-${version}-macosx.zip";
-      sha256 = "1m7cplak63m2rmad7f2s1iksi1qn43m2h1jm0qh3m219xcpl632i";
-    };
-  };
-
-in stdenv.mkDerivation rec {
-  inherit version;
-  name = "sonar-scanner-bin-${version}";
-
-  src = fetchurl sonarScannerArchPackage.${stdenv.hostPlatform.system};
-
-  buildInputs = [ unzip ];
-
-  installPhase = ''
-    mkdir -p $out/lib
-    cp -r lib/* $out/lib/
-    mkdir -p $out/bin
-    cp bin/* $out/bin/
-    mkdir -p $out/conf
-    cp conf/* $out/conf/
-  '';
-
-  fixupPhase = ''
-    substituteInPlace $out/bin/sonar-scanner \
-      --replace "\$sonar_scanner_home/jre" "${lib.getBin jre}"
-  '';
-
-  meta = with lib; {
-    homepage = https://github.com/SonarSource/sonar-scanner-cli;
-    description = "SonarQube Scanner used to start code analysis";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ peterromfeldhk ];
-    platforms = builtins.attrNames sonarScannerArchPackage;
-  };
-}
diff --git a/pkgs/tools/security/sonar-scanner-cli/default.nix b/pkgs/tools/security/sonar-scanner-cli/default.nix
new file mode 100644
index 000000000000..f5ae475a45b0
--- /dev/null
+++ b/pkgs/tools/security/sonar-scanner-cli/default.nix
@@ -0,0 +1,47 @@
+{ stdenv, lib, fetchurl, unzip, jre }:
+
+let
+
+  version = "4.5.0.2216";
+
+  sonarScannerArchPackage = {
+    "x86_64-linux" = {
+      url = "https://binaries.sonarsource.com/Distribution/sonar-scanner-cli/sonar-scanner-cli-${version}-linux.zip";
+      sha256 = "sha256-rmvDb5l2BGV8j94Uhu2kJXwoDAHA3VncAahqGvLY3I0=";
+    };
+    "x86_64-darwin" = {
+      url = "https://binaries.sonarsource.com/Distribution/sonar-scanner-cli/sonar-scanner-cli-${version}-macosx.zip";
+      sha256 = "1g3lldpkrjlvwld9h82hlwclyplxpbk4q3nq59ylw4dhp26kb993";
+    };
+  };
+
+in stdenv.mkDerivation rec {
+  inherit version;
+  pname = "sonar-scanner-cli";
+
+  src = fetchurl sonarScannerArchPackage.${stdenv.hostPlatform.system};
+
+  buildInputs = [ unzip ];
+
+  installPhase = ''
+    mkdir -p $out/lib
+    cp -r lib/* $out/lib/
+    mkdir -p $out/bin
+    cp bin/* $out/bin/
+    mkdir -p $out/conf
+    cp conf/* $out/conf/
+  '';
+
+  fixupPhase = ''
+    substituteInPlace $out/bin/sonar-scanner \
+      --replace "\$sonar_scanner_home/jre" "${lib.getBin jre}"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/SonarSource/sonar-scanner-cli";
+    description = "SonarQube Scanner used to start code analysis";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ peterromfeldhk ];
+    platforms = builtins.attrNames sonarScannerArchPackage;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f4865285625..efb919fa04db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7114,7 +7114,7 @@ in
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  sonar-scanner-bin = callPackage ../tools/security/sonar-scanner-bin { };
+  sonar-scanner-cli = callPackage ../tools/security/sonar-scanner-cli { };
 
   solr = callPackage ../servers/search/solr { };
   solr_7 = solr;
