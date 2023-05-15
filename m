From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/46] libvshadow-python: init at 20221030
Date: Mon, 15 May 2023 13:31:31 +0000
Message-ID: <232046.patch.e9bdda2e1ac0@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/e9bdda2e1ac0cbbba761734472f06c2c7e5437bd
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libvshadow-python/default.nix             | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libvshadow-python/default.nix

diff --git a/pkgs/development/python-modules/libvshadow-python/default.nix b/pkgs/development/python-modules/libvshadow-python/default.nix
new file mode 100644
index 000000000000..8de22c317ec0
--- /dev/null
+++ b/pkgs/development/python-modules/libvshadow-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libvshadow-python";
+
+  version = "20221030";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-U9cwm8Nye9eDb77FkB39U3fBMqn1jCEqpbizcXZCLQg=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libvshadow";
+    downloadPage = "https://github.com/libyal/libvshadow/releases";
+    homepage = "https://github.com/libyal/libvshadow/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c8104a93496..23167ef369df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5769,6 +5769,8 @@ self: super: with self; {
 
   libvsgpt-python = callPackage ../development/python-modules/libvsgpt-python { };
 
+  libvshadow-python = callPackage ../development/python-modules/libvshadow-python { };
+
   libxml2 = (toPythonModule (pkgs.libxml2.override {
     pythonSupport = true;
     inherit python;
