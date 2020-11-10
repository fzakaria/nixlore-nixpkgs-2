From: "James Earl Douglas" <james@earldouglas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Archi: init at 4.7.1
Date: Tue, 10 Nov 2020 22:28:54 +0000
Message-ID: <103355.patch.053d44004fc3@nixpkgs.nixlore.dev>
In-Reply-To: <103355@nixpkgs.nixlore.dev>
References: <103355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103355/commits/053d44004fc33f817361f321abd884913561f43a
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/Archi/default.nix | 44 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/tools/misc/Archi/default.nix

diff --git a/pkgs/tools/misc/Archi/default.nix b/pkgs/tools/misc/Archi/default.nix
new file mode 100644
index 000000000000..4d42f17415d8
--- /dev/null
+++ b/pkgs/tools/misc/Archi/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, fetchurl }:
+
+let version = "4.7.1";
+in stdenv.mkDerivation {
+
+  pname = "Archi";
+  inherit version;
+
+  src =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      fetchurl {
+        url = "https://www.archimatetool.com/downloads/archi/Archi-Linux64-${version}.tgz";
+        sha256 = "0sd57cfnh5q2p17sd86c8wgmqyipg29rz6iaa5brq8mwn8ps2fdw";
+      }
+    else if stdenv.hostPlatform.system == "x86_64-linux" then
+      throw "Unsupported system"
+      /*
+       * A Mac version is available; needs to be tested on a Mac system:
+       * fetchurl {
+       *   url = "https://www.archimatetool.com/downloads/archi/Archi-Mac-${version}.zip";
+       *   sha256 = "0zg0bs9i2kkr11bbssfxhrp4ym2zzhb2bk7m38z9cj99h7pmgyhr";
+       * }
+       */
+    else
+       throw "Unsupported system";
+
+  installPhase = ''
+    cp -r . $out
+    mkdir -p $out/bin
+    ln -s $out/Archi $out/bin/Archi
+  '';
+
+  meta = {
+    description = "ArchiMate modelling toolkit";
+    longDescription = ''
+      Archi is an open source modelling toolkit to create ArchiMate
+      models and sketches.
+    '';
+    homepage = "https://www.archimatetool.com/";
+    license = stdenv.lib.licenses.mit;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.earldouglas ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a2380317a13..e50c24bf0485 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -688,6 +688,8 @@ in
     inherit (darwin.apple_sdk.frameworks) Carbon Cocoa Kernel;
   };
 
+  Archi = callPackage ../tools/misc/Archi { };
+
   cool-retro-term = libsForQt5.callPackage ../applications/terminal-emulators/cool-retro-term { };
 
   eterm = callPackage ../applications/terminal-emulators/eterm { };
