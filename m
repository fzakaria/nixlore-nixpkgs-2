From: "Andrei Hava" <andrei.hava@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muon-ssh: init at 2.2.0
Date: Sun, 18 Jun 2023 16:23:27 +0000
Message-ID: <238448.patch.8495b21b234c@nixpkgs.nixlore.dev>
In-Reply-To: <238448@nixpkgs.nixlore.dev>
References: <238448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238448/commits/8495b21b234c47fc5e111d33376284eb309bc239
X-GitHub-Login: devpikachu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/muon-ssh/0001-fix.patch | 188 ++++++++++++++++++
 pkgs/tools/networking/muon-ssh/default.nix    |  94 +++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 284 insertions(+)
 create mode 100644 pkgs/tools/networking/muon-ssh/0001-fix.patch
 create mode 100644 pkgs/tools/networking/muon-ssh/default.nix

diff --git a/pkgs/tools/networking/muon-ssh/0001-fix.patch b/pkgs/tools/networking/muon-ssh/0001-fix.patch
new file mode 100644
index 000000000000..1be4246cf291
--- /dev/null
+++ b/pkgs/tools/networking/muon-ssh/0001-fix.patch
@@ -0,0 +1,188 @@
+diff --git a/muon-app/pom.xml b/muon-app/pom.xml
+index c83fdf1..2ca0cbd 100644
+--- a/muon-app/pom.xml
++++ b/muon-app/pom.xml
+@@ -7,7 +7,7 @@
+     <parent>
+         <groupId>muon</groupId>
+         <artifactId>muon</artifactId>
+-        <version>2.1.0</version>
++        <version>2.2.0</version>
+     </parent>
+     <groupId>muon-app</groupId>
+     <artifactId>muon-app</artifactId>
+@@ -24,7 +24,7 @@
+         <dependency>
+             <groupId>muon-jediterm</groupId>
+             <artifactId>muon-jediterm</artifactId>
+-            <version>2.1.0</version>
++            <version>2.2.0</version>
+         </dependency>
+ 
+         <dependency>
+@@ -222,139 +222,6 @@
+                     </execution>
+                 </executions>
+             </plugin>
+-            <plugin>
+-                <artifactId>jdeb</artifactId>
+-                <groupId>org.vafer</groupId>
+-                <version>1.7</version>
+-                <executions>
+-                    <execution>
+-                        <phase>package</phase>
+-                        <goals>
+-                            <goal>jdeb</goal>
+-                        </goals>
+-                        <configuration>
+-                            <controlDir>${basedir}/src/deb/control</controlDir>
+-                            <deb>${project.build.directory}/muonssh_${project.version}.deb</deb>
+-                            <dataSet>
+-                                <data>
+-                                    <src>${basedir}/src/deb/opt/muonssh/muonssh-logo.png</src>
+-                                    <type>file</type>
+-                                    <mapper>
+-                                        <type>perm</type>
+-                                        <prefix>/opt/muonssh</prefix>
+-                                        <user>loader</user>
+-                                        <group>loader</group>
+-                                        <filemode>644</filemode>
+-                                    </mapper>
+-                                </data>
+-                                <data>
+-                                    <src>${basedir}/src/deb/usr/share/applications/muonssh.desktop</src>
+-                                    <type>file</type>
+-                                    <mapper>
+-                                        <type>perm</type>
+-                                        <prefix>/usr/share/applications</prefix>
+-                                        <user>loader</user>
+-                                        <group>loader</group>
+-                                        <filemode>644</filemode>
+-                                    </mapper>
+-                                </data>
+-                                <data>
+-                                    <src>${basedir}/src/deb/usr/bin/muonssh</src>
+-                                    <type>file</type>
+-                                    <mapper>
+-                                        <type>perm</type>
+-                                        <prefix>/usr/bin</prefix>
+-                                        <user>loader</user>
+-                                        <group>loader</group>
+-                                        <filemode>755</filemode>
+-                                    </mapper>
+-                                </data>
+-                                <data>
+-                                    <src>${project.build.directory}/${project.build.finalName}.jar</src>
+-                                    <type>file</type>
+-                                    <dst>muonssh.jar</dst>
+-                                    <mapper>
+-                                        <type>perm</type>
+-                                        <prefix>/opt/muonssh</prefix>
+-                                        <user>loader</user>
+-                                        <group>loader</group>
+-                                        <filemode>644</filemode>
+-                                    </mapper>
+-                                </data>
+-                            </dataSet>
+-                        </configuration>
+-                    </execution>
+-                </executions>
+-            </plugin>
+-            <plugin>
+-                <groupId>com.akathist.maven.plugins.launch4j</groupId>
+-                <artifactId>launch4j-maven-plugin</artifactId>
+-                <version>2.1.2</version>
+-                <executions>
+-                    <execution>
+-                        <id>l4j-clui</id>
+-                        <phase>package</phase>
+-                        <goals>
+-                            <goal>launch4j</goal>
+-                        </goals>
+-                        <configuration>
+-                            <icon>src/exe/muonssh.ico</icon>
+-                            <headerType>console</headerType>
+-                            <outfile>target/muonssh_${project.version}.exe</outfile>
+-                            <jar>target/muonssh_${project.version}.jar</jar>
+-                            <errTitle>Failed to load muonssh</errTitle>
+-                            <downloadUrl>https://www.oracle.com/java/technologies/downloads/#java11-windows</downloadUrl>
+-                            <classPath>
+-                                <mainClass>muon.app.App</mainClass>
+-                                <addDependencies>false</addDependencies>
+-                                <preCp>anything</preCp>
+-                            </classPath>
+-                            <jre>
+-                                <minVersion>11.0.0</minVersion>
+-                            </jre>
+-                            <versionInfo>
+-                                <fileVersion>1.0.0.0</fileVersion>
+-                                <txtFileVersion>1.0.0.0</txtFileVersion>
+-                                <fileDescription>Executes muon ssh client</fileDescription>
+-                                <copyright>GPLv3.0</copyright>
+-                                <productVersion>${project.version}.0</productVersion>
+-                                <txtProductVersion>${project.version}.0</txtProductVersion>
+-                                <productName>MuonSSH</productName>
+-                                <internalName>muonssh</internalName>
+-                                <originalFilename>muonssh.exe</originalFilename>
+-                            </versionInfo>
+-                        </configuration>
+-                    </execution>
+-                </executions>
+-            </plugin>
+-            <plugin>
+-                <groupId>de.perdian.maven.plugins</groupId>
+-                <artifactId>macosappbundler-maven-plugin</artifactId>
+-                <version>1.15.0</version>
+-                <configuration>
+-                    <plist>
+-                        <CFBundleIconFile>src/dmg/muonssh-logo.icns</CFBundleIconFile>
+-                        <CFBundleDisplayName>Muon</CFBundleDisplayName>
+-                        <CFBundleDevelopmentRegion>English</CFBundleDevelopmentRegion>
+-                        <JVMMainClassName>muon.app.App</JVMMainClassName>
+-                        <JVMVersion>11+</JVMVersion>
+-                    </plist>
+-                    <!--
+-                    Uncomment it to build .dmg file
+-                    <dmg>
+-                        <generate>true</generate>
+-                    </dmg>
+-                    -->
+-                </configuration>
+-                <executions>
+-                    <execution>
+-                        <phase>package</phase>
+-                        <goals>
+-                            <goal>bundle</goal>
+-                        </goals>
+-                    </execution>
+-                </executions>
+-            </plugin>
+         </plugins>
+     </build>
+     <repositories>
+diff --git a/muon-jediterm/pom.xml b/muon-jediterm/pom.xml
+index b7d8b22..0ed500f 100644
+--- a/muon-jediterm/pom.xml
++++ b/muon-jediterm/pom.xml
+@@ -7,7 +7,7 @@
+ 	<parent>
+ 		<groupId>muon</groupId>
+ 		<artifactId>muon</artifactId>
+-		<version>2.1.0</version>
++		<version>2.2.0</version>
+ 	</parent>
+ 	<groupId>muon-jediterm</groupId>
+ 	<artifactId>muon-jediterm</artifactId>
+diff --git a/pom.xml b/pom.xml
+index d913cc9..8f4062b 100644
+--- a/pom.xml
++++ b/pom.xml
+@@ -3,7 +3,7 @@
+   <modelVersion>4.0.0</modelVersion>
+   <groupId>muon</groupId>
+   <artifactId>muon</artifactId>
+-  <version>2.1.0</version>
++  <version>2.2.0</version>
+   <packaging>pom</packaging>
+   <modules>
+     <module>muon-app</module>
diff --git a/pkgs/tools/networking/muon-ssh/default.nix b/pkgs/tools/networking/muon-ssh/default.nix
new file mode 100644
index 000000000000..a4fb0740a51c
--- /dev/null
+++ b/pkgs/tools/networking/muon-ssh/default.nix
@@ -0,0 +1,94 @@
+{ stdenv
+, lib
+, fetchgit
+, jdk11
+, maven
+, makeWrapper
+, makeDesktopItem
+, copyDesktopItems
+}:
+
+stdenv.mkDerivation rec {
+  pname = "muon-ssh";
+  version = "2.2.0";
+
+  src = fetchgit {
+    url = "https://github.com/devlinx9/muon-ssh";
+    rev = "refs/tags/v2.2.0";
+    hash = "sha256-eDAoKGrIBIPNLae0R0VSb0E/Nm/1TgLw2NWd3TKRibk=";
+  };
+
+  patches = [
+    ./0001-fix.patch
+  ];
+
+  fetchedMavenDeps = stdenv.mkDerivation ({
+    name = "${pname}-${version}-maven-deps";
+    inherit src patches;
+
+    nativeBuildInputs = [
+      maven
+    ];
+
+    buildPhase = ''
+      while mvn package -Dmaven.repo.local=$out/.m2 -Dmaven.wagon.rto=5000; [ $? = 1 ]; do
+        echo "timeout, restart maven to continue downloading"
+      done
+    '';
+
+    # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
+    installPhase = ''
+      find $out/.m2 -type f -regex '.+\\(\\.lastUpdated\\|resolver-status\\.properties\\|_remote\\.repositories\\)' -delete
+    '';
+
+    outputHashMode = "recursive";
+    outputHash = "sha256-ms0Vr3kpzEqoh8oJT8uBEx4r+vZ/kU4iksmapQXPRW0=";
+  });
+
+  nativeBuildInputs = [
+    maven
+    jdk11
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  buildPhase = ''
+    mvnDeps=$(cp -dpR ${fetchedMavenDeps}/.m2 ./ && chmod +w -R .m2 && pwd)
+    mvn -B -U package --file pom.xml --offline "-Dmaven.repo.local=$mvnDeps/.m2"
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/opt
+
+    cp /build/muon-ssh/muon-app/target/muonssh_${version}.jar $out/opt/${pname}-${version}.jar
+
+    makeWrapper ${jdk11}/bin/java $out/bin/${pname} --add-flags "-jar $out/opt/${pname}-${version}.jar"
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = pname;
+      icon = pname;
+      desktopName = "Muon SSH";
+      genericName = "Muon SSH";
+      comment = meta.description;
+      type = "Application";
+      categories = [ "Network" ];
+    })
+  ];
+
+  meta = with lib; {
+    description = "Easy and fun way to work with remote servers over SSH.";
+    homepage = "https://github.com/devlinx9/muon-ssh";
+    sourceProvenance = with sourceTypes; [ fromSource ];
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      devpikachu
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4fd32339b89..1a9e1ab15e71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19088,6 +19088,8 @@ with pkgs;
 
   msitools = callPackage ../development/tools/misc/msitools { };
 
+  muon-ssh = callPackage ../tools/networking/muon-ssh { };
+
   haskell-ci = haskell.lib.compose.justStaticExecutables haskellPackages.haskell-ci;
 
   neoload = callPackage ../development/tools/neoload {
