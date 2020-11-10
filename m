From: "James Earl Douglas" <james@earldouglas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Rename Archi dir to archi
Date: Tue, 10 Nov 2020 22:28:59 +0000
Message-ID: <103355.patch.71866d5393e2@nixpkgs.nixlore.dev>
In-Reply-To: <103355@nixpkgs.nixlore.dev>
References: <103355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103355/commits/71866d5393e2207d475fc91d1615e0cf9ad73670
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/Archi/default.nix | 45 -------------------------------
 pkgs/tools/misc/archi/default.nix | 45 +++++++++++++++++++++++++++++++
 2 files changed, 45 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/tools/misc/Archi/default.nix
 create mode 100644 pkgs/tools/misc/archi/default.nix

diff --git a/pkgs/tools/misc/Archi/default.nix b/pkgs/tools/misc/Archi/default.nix
deleted file mode 100644
index 051661f96fef..000000000000
--- a/pkgs/tools/misc/Archi/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ stdenv, fetchurl, fetchzip }:
-
-stdenv.mkDerivation rec {
-
-  pname = "Archi";
-  version = "4.7.1";
-
-  src =
-    if stdenv.hostPlatform.system == "x86_64-linux" then
-      fetchurl {
-        url = "https://www.archimatetool.com/downloads/archi/Archi-Linux64-${version}.tgz";
-        sha256 = "0sd57cfnh5q2p17sd86c8wgmqyipg29rz6iaa5brq8mwn8ps2fdw";
-      }
-    else if stdenv.hostPlatform.system == "x86_64-darwin" then
-      fetchzip {
-        url = "https://www.archimatetool.com/downloads/archi/Archi-Mac-${version}.zip";
-        sha256 = "1h05lal5jnjwm30dbqvd6gisgrmf1an8xf34f01gs9pwqvqfvmxc";
-      }
-    else
-      throw "Unsupported system";
-
-  installPhase =
-    if stdenv.hostPlatform.system == "x86_64-linux" then
-      ''
-        install -Dm755 Archi $out/bin/Archi
-        rm Archi
-      ''
-    else
-      ''
-        mkdir -p "$out/Applications"
-        mv Archi.app "$out/Applications/"
-      '';
-
-  meta = with stdenv.lib; {
-    description = "ArchiMate modelling toolkit";
-    longDescription = ''
-      Archi is an open source modelling toolkit to create ArchiMate
-      models and sketches.
-    '';
-    homepage = "https://www.archimatetool.com/";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ earldouglas SuperSandro2000 ];
-  };
-}
diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
new file mode 100644
index 000000000000..051661f96fef
--- /dev/null
+++ b/pkgs/tools/misc/archi/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, fetchurl, fetchzip }:
+
+stdenv.mkDerivation rec {
+
+  pname = "Archi";
+  version = "4.7.1";
+
+  src =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      fetchurl {
+        url = "https://www.archimatetool.com/downloads/archi/Archi-Linux64-${version}.tgz";
+        sha256 = "0sd57cfnh5q2p17sd86c8wgmqyipg29rz6iaa5brq8mwn8ps2fdw";
+      }
+    else if stdenv.hostPlatform.system == "x86_64-darwin" then
+      fetchzip {
+        url = "https://www.archimatetool.com/downloads/archi/Archi-Mac-${version}.zip";
+        sha256 = "1h05lal5jnjwm30dbqvd6gisgrmf1an8xf34f01gs9pwqvqfvmxc";
+      }
+    else
+      throw "Unsupported system";
+
+  installPhase =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      ''
+        install -Dm755 Archi $out/bin/Archi
+        rm Archi
+      ''
+    else
+      ''
+        mkdir -p "$out/Applications"
+        mv Archi.app "$out/Applications/"
+      '';
+
+  meta = with stdenv.lib; {
+    description = "ArchiMate modelling toolkit";
+    longDescription = ''
+      Archi is an open source modelling toolkit to create ArchiMate
+      models and sketches.
+    '';
+    homepage = "https://www.archimatetool.com/";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ earldouglas SuperSandro2000 ];
+  };
+}
