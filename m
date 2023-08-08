From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Enforce plugin versions for pogo
Date: Tue, 08 Aug 2023 12:45:33 +0000
Message-ID: <247936.patch.c49c8f72c75a@nixpkgs.nixlore.dev>
In-Reply-To: <247936@nixpkgs.nixlore.dev>
References: <247936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247936/commits/c49c8f72c75a5448d91290db42cd8559cd967a97
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pogo-pom-version-enforce.patch            | 53 +++++++++++++++++++
 .../system/tango-controls/pogo.nix            |  4 +-
 2 files changed, 56 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/system/tango-controls/pogo-pom-version-enforce.patch

diff --git a/pkgs/applications/system/tango-controls/pogo-pom-version-enforce.patch b/pkgs/applications/system/tango-controls/pogo-pom-version-enforce.patch
new file mode 100644
index 000000000000..292dd4fcc6fc
--- /dev/null
+++ b/pkgs/applications/system/tango-controls/pogo-pom-version-enforce.patch
@@ -0,0 +1,53 @@
+diff --git a/fr.esrf.tango.pogo.parent/pom.xml b/fr.esrf.tango.pogo.parent/pom.xml
+index b64de38..6083d28 100755
+--- a/fr.esrf.tango.pogo.parent/pom.xml
++++ b/fr.esrf.tango.pogo.parent/pom.xml
+@@ -91,8 +91,46 @@
+     </distributionManagement>
+ 
+     <build>
+-        <plugins>
+-            <plugin>
++      <plugins>
++	<plugin>
++	  <groupId>org.apache.maven.plugins</groupId>
++	  <artifactId>maven-install-plugin</artifactId>
++	  <version>2.4</version>
++	</plugin>
++	<plugin>
++	  <groupId>org.apache.maven.plugins</groupId>
++	  <artifactId>maven-site-plugin</artifactId>
++	  <version>3.3</version>
++	</plugin>
++	<plugin>
++	  <groupId>org.apache.maven.plugins</groupId>
++	  <artifactId>maven-surefire-plugin</artifactId>
++	  <version>2.12.4</version>
++	</plugin>
++	<plugin>
++	  <groupId>org.apache.maven.plugins</groupId>
++	  <artifactId>maven-jar-plugin</artifactId>
++	  <version>2.4</version>
++	</plugin>
++	  <plugin>
++	    <groupId>org.apache.maven.plugins</groupId>
++	    <artifactId>maven-enforcer-plugin</artifactId>
++	    <version>3.3.0</version>
++	    <executions>
++	      <execution>
++		<id>enforce-plugin-versions</id>
++		<goals>
++		  <goal>enforce</goal>
++		</goals>
++		<configuration>
++		  <rules>
++		    <requirePluginVersions />
++		  </rules>
++		</configuration>
++	      </execution>
++	    </executions>
++	  </plugin>
++	  <plugin>
+                 <artifactId>maven-deploy-plugin</artifactId>
+                 <version>3.0.0-M1</version>
+             </plugin>
diff --git a/pkgs/applications/system/tango-controls/pogo.nix b/pkgs/applications/system/tango-controls/pogo.nix
index f5449758440e..245dfb610cd8 100644
--- a/pkgs/applications/system/tango-controls/pogo.nix
+++ b/pkgs/applications/system/tango-controls/pogo.nix
@@ -19,6 +19,8 @@ mavenJdk11.buildMavenPackage rec {
     hash = "sha256-e2uZgq57Xf9b2i0ZBkijoMWjSGtmgJ+nz8NVT1qMQE4=";
   };
 
+  patches = [ ./pogo-pom-version-enforce.patch ];
+
   postUnpack = ''
     rm -r source/org.tango.pogo.pogo_gui/src/existingcode
   '';
@@ -36,7 +38,7 @@ mavenJdk11.buildMavenPackage rec {
     '';
   };
 
-  mvnHash = "sha256-mN8FfPAGhjJVHGAfd0AYwLuzkE4uaQjE1mr1AKuQapo=";
+  mvnHash = "sha256-o+sz1r/IsDQ+kSSROHaH/UPNyrluGd687iXFTnylXCQ=";
 
   nativeBuildInputs = [ makeWrapper ];
 
