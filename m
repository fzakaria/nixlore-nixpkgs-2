From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/46] libcreg-python: init at 20221022
Date: Mon, 15 May 2023 13:31:02 +0000
Message-ID: <232046.patch.5b927d3775df@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/5b927d3775df4da743d1984be44096da3a50c46a
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libcreg-python/default.nix | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libcreg-python/default.nix

diff --git a/pkgs/development/python-modules/libcreg-python/default.nix b/pkgs/development/python-modules/libcreg-python/default.nix
new file mode 100644
index 000000000000..1ad4faffb9d1
--- /dev/null
+++ b/pkgs/development/python-modules/libcreg-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libcreg-python";
+
+  version = "20221022";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-N/E0u3WyXe+zRT0NAr0OoeqlNiQQcZsI6hTgD+JhsAo=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libcreg";
+    downloadPage = "https://github.com/libyal/libcreg/releases";
+    homepage = "https://github.com/libyal/libcreg/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 94154d216344..0dad4bbc03f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5583,6 +5583,8 @@ self: super: with self; {
 
   libcloud = callPackage ../development/python-modules/libcloud { };
 
+  libcreg-python = callPackage ../development/python-modules/libcreg-python { };
+
   libcst = callPackage ../development/python-modules/libcst { };
 
   libevdev = callPackage ../development/python-modules/libevdev { };
