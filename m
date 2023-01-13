From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pyston-autoload: init at 2.3.5
Date: Fri, 13 Jan 2023 11:08:48 +0000
Message-ID: <210516.patch.7c12449a955e@nixpkgs.nixlore.dev>
In-Reply-To: <210516@nixpkgs.nixlore.dev>
References: <210516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210516/commits/7c12449a955eba23b6f5141b9ab85c9555e5f778
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyston-autoload/default.nix               | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyston-autoload/default.nix

diff --git a/pkgs/development/python-modules/pyston-autoload/default.nix b/pkgs/development/python-modules/pyston-autoload/default.nix
new file mode 100644
index 000000000000..9ca076e75769
--- /dev/null
+++ b/pkgs/development/python-modules/pyston-autoload/default.nix
@@ -0,0 +1,24 @@
+{ lib, fetchPypi, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "pyston-autoload";
+  version = "2.3.5";
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit version format;
+    pname = "pyton_autoload";
+    sha256 = "0n1k83ww0pr4q6z0h7p8hvy21hcgb96jvgllfbwhvvyf37h3wlll";
+    dist = "cp310";
+    python = "cp310";
+    platform = "manylinux2014_x86_64";
+  };
+
+  meta = with lib; {
+    description = "Automatically loads and enables pyston";
+    homepage = "https://www.github.com/pyston/pyston";
+    license = licenses.unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6bb0f8028e3..3e7cb9dff0b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8797,6 +8797,8 @@ self: super: with self; {
     inherit (pkgs) systemd;
   };
 
+  pyston-autoload = callPackage ../development/python-modules/pyston-autoload { };
+
   PyStemmer = callPackage ../development/python-modules/pystemmer { };
 
   pystray = callPackage ../development/python-modules/pystray { };
