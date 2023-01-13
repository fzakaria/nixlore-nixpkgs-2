From: "Ben Booth" <benwbooth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jxplorer: init at 3.3.1.2
Date: Fri, 13 Jan 2023 00:26:01 +0000
Message-ID: <210460.patch.62c6d4d1f89d@nixpkgs.nixlore.dev>
In-Reply-To: <210460@nixpkgs.nixlore.dev>
References: <210460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210460/commits/62c6d4d1f89dac1e3843905f705f90d6ba61e7ef
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/jxplorer/default.nix | 45 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/tools/networking/jxplorer/default.nix

diff --git a/pkgs/tools/networking/jxplorer/default.nix b/pkgs/tools/networking/jxplorer/default.nix
new file mode 100644
index 000000000000..d59ea23fb797
--- /dev/null
+++ b/pkgs/tools/networking/jxplorer/default.nix
@@ -0,0 +1,45 @@
+{ lib, stdenv, fetchurl, makeDesktopItem, ant, jdk8 }:
+
+stdenv.mkDerivation rec {
+  pname   = "jxplorer";
+  version = "3.3.1.2";
+
+  src = fetchurl {
+    url    = "https://github.com/pegacat/${pname}/releases/download/v${version}/${pname}-${version}-project.tar.bz2";
+    sha256 = "/lWkavH51OqNFSLpgT+4WcQcfW3WvnnOkB03jB7bE/s=";
+  };
+
+  jxplorerItem = makeDesktopItem {
+    name = "JXplorer";
+    exec = "jxplorer";
+    comment = "A Java Ldap Browser";
+    desktopName = "JXplorer";
+    genericName = "Java Ldap Browser";
+  };
+
+  configurePhase = ''
+    cat >"${pname}" << EOF
+    #!/bin/sh
+    cd "$out/opt/jxplorer"
+    export JAVA_HOME="${jdk8}"
+    sh jxplorer.sh "\$@"
+    EOF
+    chmod +x "${pname}"
+  '';
+
+  installPhase = ''
+    install -d "$out/opt/jxplorer" "$out/bin" "$out/share/pixmaps" "$out/share/applications"
+    cp -r ./. "$out/opt/jxplorer"
+    install -Dm755 "${pname}" "$out/bin/${pname}"
+    cp -r "${jxplorerItem}/." "$out"
+    install -Dm644 images/JX128.png "$out/share/pixmaps/${pname}.png"
+  '';
+
+  meta = with lib; {
+    description = "A Java Ldap Browser";
+    homepage    = "https://sourceforge.net/projects/jxplorer/";
+    license     = "CA Open Source Licence Version 1.0";
+    maintainers = with maintainers; [ benwbooth ];
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed9afef7b6e1..9dc6c7b364c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30364,6 +30364,8 @@ with pkgs;
 
   openlens = callPackage ../applications/networking/cluster/openlens { };
 
+  jxplorer = callPackage ../tools/networking/jxplorer { };
+
   leo-editor = libsForQt5.callPackage ../applications/editors/leo-editor { };
 
   libowfat = callPackage ../development/libraries/libowfat { };
