From: "gekoke" <gekoke@lazycantina.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pywalfox: init at 2.7.4
Date: Sun, 06 Nov 2022 02:18:53 +0000
Message-ID: <199805.patch.e213f8c32942@nixpkgs.nixlore.dev>
In-Reply-To: <199805@nixpkgs.nixlore.dev>
References: <199805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199805/commits/e213f8c329429cac1715a86eec617a93783bb99c
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywalfox/default.nix       | 26 +++++++++++++++++++
 .../python-modules/pywalfox/no-chmod.patch    | 18 +++++++++++++
 .../python-modules/pywalfox/no-modules.patch  | 10 +++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 4 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywalfox/default.nix
 create mode 100644 pkgs/development/python-modules/pywalfox/no-chmod.patch
 create mode 100644 pkgs/development/python-modules/pywalfox/no-modules.patch

diff --git a/pkgs/development/python-modules/pywalfox/default.nix b/pkgs/development/python-modules/pywalfox/default.nix
new file mode 100644
index 000000000000..283db2a6aed6
--- /dev/null
+++ b/pkgs/development/python-modules/pywalfox/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "pywalfox";
+  version = "2.7.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-Wec9fic4lXT7gBY04D2EcfCb/gYoZcrYA/aMRWaA7WY=";
+  };
+
+  patches = [
+    ./no-modules.patch
+
+    # Removes calls to change file permissions that are already set properly when
+    # appearing in the Nix store, thereby preventing some warning messages.
+    ./no-chmod.patch
+  ];
+
+  meta = with lib; {
+    description = "Pywalfox - Native messaging host";
+    homepage = "https://github.com/Frewacom/pywalfox";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ gekoke ];
+  };
+}
diff --git a/pkgs/development/python-modules/pywalfox/no-chmod.patch b/pkgs/development/python-modules/pywalfox/no-chmod.patch
new file mode 100644
index 000000000000..0f08e08587ba
--- /dev/null
+++ b/pkgs/development/python-modules/pywalfox/no-chmod.patch
@@ -0,0 +1,18 @@
+diff --git a/pywalfox/install.py b/pywalfox/install.py
+index 8fdddb5..230d75a 100644
+--- a/pywalfox/install.py
++++ b/pywalfox/install.py
+@@ -207,13 +207,11 @@ def linux_setup(manifest_path_key):
+     """Linux installation."""
+     manifest_path = MANIFEST_TARGET_PATHS_LINUX[manifest_path_key]
+     copy_manifest(manifest_path, BIN_PATH_UNIX)
+-    set_executable_permissions(BIN_PATH_UNIX)
+ 
+ def darwin_setup(manifest_path_key):
+     """MacOS installation."""
+     manifest_path = MANIFEST_TARGET_PATHS_DARWIN[manifest_path_key]
+     copy_manifest(manifest_path, BIN_PATH_UNIX)
+-    set_executable_permissions(BIN_PATH_UNIX)
+ 
+ def start_setup(global_install):
+     """
diff --git a/pkgs/development/python-modules/pywalfox/no-modules.patch b/pkgs/development/python-modules/pywalfox/no-modules.patch
new file mode 100644
index 000000000000..0ec1b3786f4e
--- /dev/null
+++ b/pkgs/development/python-modules/pywalfox/no-modules.patch
@@ -0,0 +1,10 @@
+diff --git a/pywalfox/bin/main.sh b/pywalfox/bin/main.sh
+index dd37a41..0ffff27 100755
+--- a/pywalfox/bin/main.sh
++++ b/pywalfox/bin/main.sh
+@@ -7,4 +7,4 @@ if [[ ${#macOS} > 0  ]]; then
+     pywalfox start
+ fi
+
+-python -m pywalfox start || python3 -m pywalfox start || python2.7 -m pywalfox start || python3.9 -m pywalfox start
++pywalfox start
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7abe843bf111..cee662ef7c32 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9373,6 +9373,8 @@ self: super: with self; {
 
   pywal = callPackage ../development/python-modules/pywal { };
 
+  pywalfox = callPackage ../development/python-modules/pywalfox { };
+
   pywatchman = callPackage ../development/python-modules/pywatchman { };
 
   pywavelets = callPackage ../development/python-modules/pywavelets { };
