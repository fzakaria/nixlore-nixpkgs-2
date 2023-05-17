From: "Rohan" <rohan@coinzoom.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dbeaver: 23.0.4 pin dependencies
Date: Wed, 17 May 2023 04:49:31 +0000
Message-ID: <232348.patch.47325cc14272@nixpkgs.nixlore.dev>
In-Reply-To: <232348@nixpkgs.nixlore.dev>
References: <232348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232348/commits/47325cc1427234c1e754206e89ad90c93b515969
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids mvnSha256 mismatch
---
 pkgs/applications/misc/dbeaver/default.nix    |  5 +-
 .../misc/dbeaver/pin-dependencies.patch       | 55 +++++++++++++++++++
 2 files changed, 59 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/misc/dbeaver/pin-dependencies.patch

diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
index 1d50ecb60b40..902826460b46 100644
--- a/pkgs/applications/misc/dbeaver/default.nix
+++ b/pkgs/applications/misc/dbeaver/default.nix
@@ -28,7 +28,8 @@ in
   maven = mavenJdk17;
 }) rec {
   pname = "dbeaver";
-  version = "23.0.4"; # When updating also update mvnHash
+  version = "23.0.4"; # When updating also update pin-dependencies.patch and mvnHash
+  # see https://p2.dev.dbeaver.com/eclipse-repo/plugins/ for latest dependency versions
 
   src = fetchFromGitHub {
     owner = "dbeaver";
@@ -73,6 +74,8 @@ in
     })
   ];
 
+  patches = [ ./pin-dependencies.patch ];
+
   installPhase =
     let
       productTargetPath = "product/community/target/products/org.jkiss.dbeaver.core.product";
diff --git a/pkgs/applications/misc/dbeaver/pin-dependencies.patch b/pkgs/applications/misc/dbeaver/pin-dependencies.patch
new file mode 100644
index 000000000000..71a7bbda9274
--- /dev/null
+++ b/pkgs/applications/misc/dbeaver/pin-dependencies.patch
@@ -0,0 +1,55 @@
+diff --git a/product/localRepository/pom.xml b/product/localRepository/pom.xml
+index e67eaddb06..3d77fcf7bb 100644
+--- a/product/localRepository/pom.xml
++++ b/product/localRepository/pom.xml
+@@ -42,39 +42,39 @@
+ 								<artifact><id>com.ibm.icu:com.ibm.icu.base:58.2.0</id></artifact>
+ 
+ 								<!-- ANTLR -->
+-								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.antlr4:LATEST</id></artifact>
++								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.antlr4:1.0.0</id></artifact>
+ 
+ 								<!-- GEF3 -->
+ 								<artifact><id>org.eclipse.draw2dl.plugins:org.eclipse.draw2dl:3.12.100-SNAPSHOT</id></artifact>
+ 								<artifact><id>org.eclipse.gef3.plugins:org.eclipse.gef3:3.12.100-SNAPSHOT</id></artifact>
+ 
+ 								<!-- POI and dependencies -->
+-								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.apache.poi:LATEST</id></artifact>
++								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.apache.poi:4.1.1</id></artifact>
+ 
+ 								<!-- GIS -->
+-								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.gis:LATEST</id></artifact>
++								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.gis:2.0.6</id></artifact>
+ 
+ 								<!-- JFreeChart -->
+-								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.jfreechart:LATEST</id></artifact>
++								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.jfreechart:1.0.23</id></artifact>
+ 
+ 								<!-- SSH and BouncyCastle -->
+ 								<artifact><id>com.jcraft:jsch:0.2.7</id></artifact>
+-								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.sshj:LATEST</id></artifact>
++								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.sshj:0.34.1</id></artifact>
+ 								<!-- Ant minimized -->
+ 								<artifact><id>org.jkiss.bundle:org.apache.ant:1.10.0</id></artifact>
+ 
+ 								<!-- Batik -->
+-								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.apache.batik:LATEST</id></artifact>
++								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.apache.batik:1.14.0</id></artifact>
+ 								<!-- GraphQL -->
+-								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.graphql.java:LATEST</id></artifact>
++								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.graphql.java:12.1.1</id></artifact>
+ 								<!-- DBCP -->
+-								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.apache.dbcp:LATEST</id></artifact>
++								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.apache.dbcp:2.7.0</id></artifact>
+ 
+ 								<!-- Jetty -->
+-								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.jetty.server:LATEST</id></artifact>
+-								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.jetty.websocket:LATEST</id></artifact>
++								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.jetty.server:1.0.2</id></artifact>
++								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.jetty.websocket:1.0.5</id></artifact>
+ 								<!-- GPT -->
+-								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.gpt3:LATEST</id></artifact>
++								<artifact><id>org.jkiss.bundle:org.jkiss.bundle.gpt3:0.11.1</id></artifact>
+ 
+ 								<!-- Tests. Mockito-all is kept for old version build support. -->
+ <!--								<artifact><id>org.mockito:mockito-all:1.10.19</id></artifact>-->
