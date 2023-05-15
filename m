From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/46] libvmdk-python: init at 20221124
Date: Mon, 15 May 2023 13:31:29 +0000
Message-ID: <232046.patch.386bc78f14e2@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/386bc78f14e2234947f8f77f129cf22177c5648d
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libvmdk-python/default.nix | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/libvmdk-python/default.nix

diff --git a/pkgs/development/python-modules/libvmdk-python/default.nix b/pkgs/development/python-modules/libvmdk-python/default.nix
new file mode 100644
index 000000000000..7e26eaa1aa99
--- /dev/null
+++ b/pkgs/development/python-modules/libvmdk-python/default.nix
@@ -0,0 +1,23 @@
+{ buildPythonPackage, fetchPypi, lib, zlib }:
+
+buildPythonPackage rec {
+  pname = "libvmdk-python";
+
+  version = "20221124";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-gUgogP/ccPfO5auRKEd5Q5B0GrRIleLt+By3LXiOYXo=";
+  };
+
+  buildInputs = [ zlib ];
+
+  meta = with lib; {
+    description = "Python bindings module for libvmdk";
+    downloadPage = "https://github.com/libyal/libvmdk/releases";
+    homepage = "https://github.com/libyal/libvmdk/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 51f5fc9fe615..30faad13b932 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5765,6 +5765,8 @@ self: super: with self; {
     inherit (pkgs) libvirt;
   };
 
+  libvmdk-python = callPackage ../development/python-modules/libvmdk-python { };
+
   libxml2 = (toPythonModule (pkgs.libxml2.override {
     pythonSupport = true;
     inherit python;
