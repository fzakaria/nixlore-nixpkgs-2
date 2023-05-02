From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdfview: 3.2.0 -> 3.3.0
Date: Tue, 02 May 2023 07:24:01 +0000
Message-ID: <229424.patch.4f31422db149@nixpkgs.nixlore.dev>
In-Reply-To: <229424@nixpkgs.nixlore.dev>
References: <229424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229424/commits/4f31422db1492d3a07976676ea45b161f9cd260d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skip signing on macOS.
---
 pkgs/tools/misc/hdfview/default.nix           |  6 +++--
 .../misc/hdfview/disable-mac-signing.patch    | 26 +++++++++++++++++++
 2 files changed, 30 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/misc/hdfview/disable-mac-signing.patch

diff --git a/pkgs/tools/misc/hdfview/default.nix b/pkgs/tools/misc/hdfview/default.nix
index 10844db77ba5..e2228df32302 100644
--- a/pkgs/tools/misc/hdfview/default.nix
+++ b/pkgs/tools/misc/hdfview/default.nix
@@ -2,16 +2,18 @@
 
 stdenv.mkDerivation rec {
   pname = "hdfview";
-  version = "3.2.0";
+  version = "3.3.0";
 
   src = fetchurl {
     url = "https://support.hdfgroup.org/ftp/HDF5/releases/HDF-JAVA/${pname}-${version}/src/${pname}-${version}.tar.gz";
-    sha256 = "sha256-08De/yy9lZUIxNqccS2nL7IE/2gYo0NPAKcHH46M8rg=";
+    sha256 = "sha256-CRYWGGHCH6jdNUtEW0jv9aU9gKXAs4PnnrZLexCOJDA=";
   };
 
   patches = [
     # Hardcode isUbuntu=false to avoid calling hostname to detect os
     ./0001-Hardcode-isUbuntu-false-to-avoid-hostname-dependency.patch
+    # Disable signing on macOS
+    ./disable-mac-signing.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/tools/misc/hdfview/disable-mac-signing.patch b/pkgs/tools/misc/hdfview/disable-mac-signing.patch
new file mode 100644
index 000000000000..d7d67f7ac608
--- /dev/null
+++ b/pkgs/tools/misc/hdfview/disable-mac-signing.patch
@@ -0,0 +1,26 @@
+diff --git a/build.xml b/build.xml
+index 70ab3e2..9460321 100644
+--- a/build.xml
++++ b/build.xml
+@@ -1802,13 +1802,6 @@
+             description="Create the final package for distribution" />
+ 
+     <target name="createJPackageMac" depends="createJPackageBase" if="${isAppMac}">
+-        <!-- unlock keychain -->
+-        <exec executable="security" dir="${dist.dir}" failonerror="true">
+-            <arg value="unlock-keychain" />
+-            <arg value="-p" />
+-            <arg value="${login.keychain_key}" />
+-            <arg value="login.keychain" />
+-        </exec>
+ 
+         <echo> Create the mac jpackage</echo>
+         <exec executable="${java.home}/bin/jpackage">
+@@ -1864,7 +1857,6 @@
+             <arg value="app-image" />
+             <arg value="--icon" />
+             <arg value="${basedir}/package_files/macosx/HDFView.icns" />
+-            <arg value="--mac-sign" />
+             <arg value="--mac-package-identifier" />
+             <arg value="HDFView.hdfgroup.org" />
+             <arg value="--mac-package-name" />
