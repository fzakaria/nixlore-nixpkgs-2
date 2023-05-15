From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/46] libvsgpt-python: init at 20221029
Date: Mon, 15 May 2023 13:31:30 +0000
Message-ID: <232046.patch.b8ecf347a5f4@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/b8ecf347a5f41ecef1075747fca90bf5c062d795
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libvsgpt-python/default.nix               | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/libvsgpt-python/default.nix

diff --git a/pkgs/development/python-modules/libvsgpt-python/default.nix b/pkgs/development/python-modules/libvsgpt-python/default.nix
new file mode 100644
index 000000000000..2c148cd0365a
--- /dev/null
+++ b/pkgs/development/python-modules/libvsgpt-python/default.nix
@@ -0,0 +1,22 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libvsgpt-python";
+
+  version = "20221029";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-2GipPvRMA0viWQKIBCnp+PiLLpo4F0OeuNm0zMQ/SSU=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libvsgpt";
+    downloadPage = "https://github.com/libyal/libvsgpt/releases";
+    homepage = "https://github.com/libyal/libvsgpt/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 30faad13b932..5c8104a93496 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5767,6 +5767,8 @@ self: super: with self; {
 
   libvmdk-python = callPackage ../development/python-modules/libvmdk-python { };
 
+  libvsgpt-python = callPackage ../development/python-modules/libvsgpt-python { };
+
   libxml2 = (toPythonModule (pkgs.libxml2.override {
     pythonSupport = true;
     inherit python;
