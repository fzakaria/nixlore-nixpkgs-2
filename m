From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbeaver: 22.2.2 -> 22.3.0
Date: Mon, 19 Dec 2022 20:17:51 +0000
Message-ID: <206910.patch.4e69e849769c@nixpkgs.nixlore.dev>
In-Reply-To: <206910@nixpkgs.nixlore.dev>
References: <206910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206910/commits/4e69e849769cf65cc9f88d1df3667a4a750f0ac8
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dbeaver/default.nix    | 18 +++++++----
 .../misc/dbeaver/fix-api-mismatch.diff        | 24 +++++++++++++++
 pkgs/applications/misc/dbeaver/pin-deps.diff  | 30 +++++++++++++++++++
 pkgs/development/java-modules/maven-fod.nix   |  3 ++
 4 files changed, 69 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/misc/dbeaver/fix-api-mismatch.diff
 create mode 100644 pkgs/applications/misc/dbeaver/pin-deps.diff

diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
index 07d0534f0734..afd3dcc8bd71 100644
--- a/pkgs/applications/misc/dbeaver/default.nix
+++ b/pkgs/applications/misc/dbeaver/default.nix
@@ -19,20 +19,25 @@
 , javaPackages
 }:
 
-(javaPackages.mavenfod.override {
-  inherit maven; # use overridden maven version (see dbeaver's entry in all-packages.nix)
-}) rec {
+javaPackages.mavenfod rec {
   pname = "dbeaver";
-  version = "22.2.2"; # When updating also update mvnSha256
+  version = "22.3.0"; # When updating also update mvnHash and ./pin-deps.diff
 
   src = fetchFromGitHub {
     owner = "dbeaver";
     repo = "dbeaver";
     rev = version;
-    sha256 = "sha256-TUdtrhQ1JzqZx+QNauNA1P/+WDSSeOGIgGX3SdS0JTI=";
+    hash = "sha256-ynIpgecJy8mtywpNVTC6+Ws+uFcJC5xcPsjrMZtBxLo=";
   };
 
-  mvnSha256 = "uu7UNRIuAx2GOh4+YxxoGRcV5QO8C72q32e0ynJdgFo=";
+  mvnPatches = [
+    # https://github.com/NixOS/nixpkgs/pull/198222#pullrequestreview-1190679686
+    ./pin-deps.diff
+    # https://github.com/dbeaver/dbeaver/issues/18481
+    ./fix-api-mismatch.diff
+  ];
+
+  mvnHash = "sha256-cvSk/yUYNwWK5jaoxzUB562swMcnZY6rTIDCoAaKIi0=";
   mvnParameters = "-P desktop,all-platforms";
 
   nativeBuildInputs = [
@@ -134,5 +139,6 @@
     license = licenses.asl20;
     platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
     maintainers = with maintainers; [ jojosch mkg20001 ];
+    changelog = "https://github.com/dbeaver/dbeaver/releases/tag/${version}";
   };
 }
diff --git a/pkgs/applications/misc/dbeaver/fix-api-mismatch.diff b/pkgs/applications/misc/dbeaver/fix-api-mismatch.diff
new file mode 100644
index 000000000000..10c42e86ed98
--- /dev/null
+++ b/pkgs/applications/misc/dbeaver/fix-api-mismatch.diff
@@ -0,0 +1,24 @@
+diff '--color=auto' -ur a/pom.xml c/pom.xml
+--- a/pom.xml	2022-12-19 16:48:05.022375943 -0300
++++ c/pom.xml	2022-12-19 16:48:59.122024363 -0300
+@@ -11,7 +11,7 @@
+     <properties>
+         <dbeaver-version>22.3.0</dbeaver-version>
+         <dbeaver-product>DBeaver</dbeaver-product>
+-        <tycho-version>3.0.0</tycho-version>
++        <tycho-version>3.0.1</tycho-version>
+         <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
+         <maven.build.timestamp.format>yyyyMMddHHmm</maven.build.timestamp.format>
+ 
+diff '--color=auto' -ur a/product/localRepository/pom.xml c/product/localRepository/pom.xml
+--- a/product/localRepository/pom.xml	2022-12-19 16:48:43.677839089 -0300
++++ c/product/localRepository/pom.xml	2022-12-19 16:49:15.780224352 -0300
+@@ -9,7 +9,7 @@
+ 	<name>DBeaver - 3rd party dependencies</name>
+ 
+ 	<properties>
+-		<tycho-version>3.0.0</tycho-version>
++		<tycho-version>3.0.1-SNAPSHOT</tycho-version>
+ 		<reficio-p2-version>1.4.1</reficio-p2-version>
+ 		<repo-name>DBeaver CE Update</repo-name>
+ 	</properties>
diff --git a/pkgs/applications/misc/dbeaver/pin-deps.diff b/pkgs/applications/misc/dbeaver/pin-deps.diff
new file mode 100644
index 000000000000..b33985f7ec3a
--- /dev/null
+++ b/pkgs/applications/misc/dbeaver/pin-deps.diff
@@ -0,0 +1,30 @@
+diff '--color=auto' -ur a/product/localRepository/pom.xml b/product/localRepository/pom.xml
+--- a/product/localRepository/pom.xml	2022-12-19 16:48:43.677839089 -0300
++++ b/product/localRepository/pom.xml	2022-12-19 13:56:10.608836334 -0300
+@@ -46,21 +46,21 @@
+ 								<artifact><id>org.eclipse.gef3.plugins:org.eclipse.gef3:3.12.100-SNAPSHOT</id></artifact>
+ 
+ 								<!-- POI and dependencies -->
+-								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.apache.poi:LATEST</id></artifact>
++								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.apache.poi:4.1.1</id></artifact>
+ 
+ 								<!-- GIS -->
+-								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.gis:LATEST</id></artifact>
++								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.gis:2.0.5</id></artifact>
+ 
+ 								<!-- JFreeChart -->
+-								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.jfreechart:LATEST</id></artifact>
++								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.jfreechart:1.0.23</id></artifact>
+ 
+ 								<!-- SSH and BouncyCastle -->
+-								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.sshj:LATEST</id></artifact>
++								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.sshj:0.34.0</id></artifact>
+ 								<!-- Ant minimized -->
+ 								<artifact><id>org.jkiss.bundle:org.apache.ant:1.10.0</id></artifact>
+ 
+ 								<!-- Batik -->
+-								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.apache.batik:LATEST</id></artifact>
++								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.apache.batik:1.14.0</id></artifact>
+ 								<!-- GraphQL -->
+ 								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.graphql.java:LATEST</id></artifact>
+ 								<!-- DBCP -->
diff --git a/pkgs/development/java-modules/maven-fod.nix b/pkgs/development/java-modules/maven-fod.nix
index ba6ec8ae9e0e..0bb5b3e5b40d 100644
--- a/pkgs/development/java-modules/maven-fod.nix
+++ b/pkgs/development/java-modules/maven-fod.nix
@@ -5,6 +5,7 @@
 
 { src
 , patches ? []
+, mvnPatches ? []
 , pname
 , version
 , mvnSha256 ? "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
@@ -26,6 +27,8 @@ stdenv.mkDerivation (rec {
       maven
     ];
 
+    patches = mvnPatches;
+
     buildPhase = ''
       mvn package -Dmaven.repo.local=$out/.m2 ${mvnParameters}
     '';
