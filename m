From: "Georges" <georges.alkhouri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tlpui: init at 1.5.0
Date: Thu, 25 Aug 2022 10:51:08 +0000
Message-ID: <188278.patch.55cf28e91d51@nixpkgs.nixlore.dev>
In-Reply-To: <188278@nixpkgs.nixlore.dev>
References: <188278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188278/commits/55cf28e91d51df77932da6c12dbf1b98ffa697b0
X-GitHub-Login: GeorgesAlkhouri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tlpui/default.nix | 55 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/tools/misc/tlpui/default.nix

diff --git a/pkgs/tools/misc/tlpui/default.nix b/pkgs/tools/misc/tlpui/default.nix
new file mode 100644
index 000000000000..8c06b84c7146
--- /dev/null
+++ b/pkgs/tools/misc/tlpui/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  pkgs,
+  wrapGAppsHook,
+  fetchFromGitHub,
+  buildPythonPackage,
+}:
+with lib;
+  buildPythonPackage rec {
+    pname = "tlpui";
+    version = "1.5.0-5";
+
+    # src = fetchFromGitHub {
+    #   owner = "d4nj1";
+    #   repo = "TLPUI";
+    #   rev = "tlpui-${version}";
+    #   sha256 = "sha256-Xzp+UrgPQ6OHEgnQ1aRvaZ+NWCSjeLdXG88zlgsaTw0=";
+    # };
+
+    src = fetchFromGitHub {
+      owner = "GeorgesAlkhouri";
+      repo = "TLPUI";
+      rev = "4c8b381f74cc7a21c0c16f86fc0626a17f984eea";
+      sha256 = "sha256-URdYZJh9dcWhdtTQee7KUUaQngTNHppL/rb2NSPrSSE=";
+    };
+
+    doCheck = false;
+    # TODO enable tests
+    # checkInputs = with pkgs.python3Packages; [tox pycodestyle];
+    # checkPhase = "tox";
+    nativeBuildInputs = [wrapGAppsHook];
+
+    buildInputs = with pkgs; [
+      gtk3
+      cairo
+      gobject-introspection
+    ];
+    # sandbox = true;
+    propagatedBuildInputs = with pkgs; with pkgs.python3Packages; [pycairo pygobject3 tlp pciutils usbutils];
+
+    meta = {
+      homepage = "https://github.com/d4nj1/TLPUI";
+      description = "A GTK user interface for TLP written in Python";
+      longDescription = ''
+        The Python scripts in this project generate a GTK-UI to change TLP configuration files easily.
+        It has the aim to protect users from setting bad configuration and to deliver a basic overview of all the valid configuration values.
+      '';
+      license = licenses.gpl2Only;
+      platforms = platforms.linux;
+      maintainers = with maintainers; [];
+    };
+  }
+# nix-build -E '((import <nixpkgs> {}).pkgs.python3Packages.callPackage (import ./default.nix) { })'
+# nix-build -E '((import ../../../../default.nix {}).pkgs.python3Packages.callPackage (import ./default.nix) { })'
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7524e08d3ea..59801e4e5ff3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30979,6 +30979,8 @@ with pkgs;
     inherit (linuxPackages) x86_energy_perf_policy;
   };
 
+  tlpui = python3Packages.callPackage ../tools/misc/tlpui { };
+
   tippecanoe = callPackage ../applications/misc/tippecanoe { };
 
   tmatrix = callPackage ../applications/misc/tmatrix { };
