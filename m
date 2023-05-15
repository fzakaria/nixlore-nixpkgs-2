From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/46] libvhdi-python: init at 20221124
Date: Mon, 15 May 2023 13:31:28 +0000
Message-ID: <232046.patch.2cbdbda72f40@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/2cbdbda72f4010e6c6751ba6b0c4fa8c298cc54c
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libvhdi-python/default.nix | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libvhdi-python/default.nix

diff --git a/pkgs/development/python-modules/libvhdi-python/default.nix b/pkgs/development/python-modules/libvhdi-python/default.nix
new file mode 100644
index 000000000000..9fcb5b05a4e2
--- /dev/null
+++ b/pkgs/development/python-modules/libvhdi-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libvhdi-python";
+
+  version = "20221124";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-IxDeXPBD8axii/2NF5ugG88GbzE64G56W1BLKgjdWQM=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libvhdi";
+    downloadPage = "https://github.com/libyal/libvhdi/releases";
+    homepage = "https://github.com/libyal/libvhdi/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7991bea99fea..51f5fc9fe615 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5759,6 +5759,8 @@ self: super: with self; {
     inherit (pkgs) libversion;
   };
 
+  libvhdi-python = callPackage ../development/python-modules/libvhdi-python { };
+
   libvirt = callPackage ../development/python-modules/libvirt {
     inherit (pkgs) libvirt;
   };
