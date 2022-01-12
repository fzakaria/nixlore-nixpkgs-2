From: "John Rinehart" <john.rinehart@ardanlabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] (nosql-workbench): init at 3.2.1
Date: Wed, 12 Jan 2022 20:20:59 +0000
Message-ID: <154802.patch.819d9ee03f87@nixpkgs.nixlore.dev>
In-Reply-To: <154802@nixpkgs.nixlore.dev>
References: <154802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154802/commits/819d9ee03f87ab9e5e319d31c8f2cf14b237ce60
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                              |  6 +++
 .../misc/nosql-workbench/default.nix          | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 62 insertions(+)
 create mode 100644 pkgs/applications/misc/nosql-workbench/default.nix

diff --git a/lib/licenses.nix b/lib/licenses.nix
index ee71488263a9..f7cd3c29455d 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -838,6 +838,12 @@ in mkLicense lset) ({
     fullName = "No Limit Public License";
   };
 
+  nosql-workbench = {
+    fullName = "NoSQL Workbench License Agreement";
+    url = "https://aws.amazon.com/nosql/nosql-workbench-license/";
+    free = false;
+  };
+
   nposl3 = {
     spdxId = "NPOSL-3.0";
     fullName = "Non-Profit Open Software License 3.0";
diff --git a/pkgs/applications/misc/nosql-workbench/default.nix b/pkgs/applications/misc/nosql-workbench/default.nix
new file mode 100644
index 000000000000..02b1bf8c6035
--- /dev/null
+++ b/pkgs/applications/misc/nosql-workbench/default.nix
@@ -0,0 +1,54 @@
+{ appimageTools, lib, fetchurl, gtk3, gsettings-desktop-schemas, makeDesktopItem }:
+
+# Based on https://gist.github.com/msteen/96cb7df66a359b827497c5269ccbbf94 and joplin-desktop nixpkgs.
+let
+  pname = "nosql-workbench";
+  version = "3.2.1";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    name = pname;
+    url = "https://s3.amazonaws.com/nosql-workbench/NoSQL%20Workbench-linux-x86_64-${version}.AppImage";
+    sha256 = "c8qX5TTpocHIhv8Co6PXDt65PJLO6IItsIBXnASt5pY=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit name src;
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "NoSQL Workbench";
+    exec = "nosql-workbench";
+    comment = "NoSQL Workbench for Amazon DynamoDB is a cross-platform client-side application for modern database development and operations and is available for Windows and macOS.";
+    desktopName = "NoSQL Workbench";
+    genericName = "DB UI";
+    categories = "Development";
+  };
+
+in
+appimageTools.wrapType2 rec {
+  inherit name src;
+
+  profile = ''
+    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
+  '';
+
+  multiPkgs = null; # no 32bit needed
+  extraPkgs = appimageTools.defaultFhsEnvArgs.multiPkgs;
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications
+    cp ${desktopItem}/share/applications/* $out/share/applications
+    cp -r ${appimageContents}/usr/share/icons/ $out/share/
+
+  '';
+
+  # below information from https://repology.org/project/nosql-workbench/information
+  meta = with lib; {
+    description = "NoSQL Workbench for Amazon DynamoDB is a cross-platform client-side application for modern database development and operations and is available for Windows and macOS";
+    homepage = "https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/workbench.html";
+    platforms = [ "x86_64-linux" ];
+    license = licenses.nosql-workbench;
+    maintainers = with maintainers; [ johnrichardrinehart ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7da8703dac6..671d867c314a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9903,6 +9903,8 @@ with pkgs;
 
   node2nix = nodePackages.node2nix;
 
+  nosql-workbench = callPackage ../applications/misc/nosql-workbench { };
+
   notesnook = callPackage ../applications/misc/notesnook { };
 
   oddjob = callPackage ../os-specific/linux/oddjob { };
