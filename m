From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/46] libmodi-python: init at 20221023
Date: Mon, 15 May 2023 13:31:18 +0000
Message-ID: <232046.patch.a61b34db7a66@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/a61b34db7a66f49a05325fbb945e093340fd4c3e
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libmodi-python/default.nix | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/libmodi-python/default.nix

diff --git a/pkgs/development/python-modules/libmodi-python/default.nix b/pkgs/development/python-modules/libmodi-python/default.nix
new file mode 100644
index 000000000000..9e2390c66c21
--- /dev/null
+++ b/pkgs/development/python-modules/libmodi-python/default.nix
@@ -0,0 +1,24 @@
+{ buildPythonPackage, fetchPypi, lib, zlib }:
+
+buildPythonPackage rec {
+  pname = "libmodi-python";
+
+  version = "20221023";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-Rlqj+f8NijKi30X/r3/6wcyYl301CH91njC86vF+3co=";
+  };
+
+  buildInputs = [ zlib ];
+
+  meta = with lib; {
+    description = "Python bindings module for libmodi";
+    downloadPage = "https://github.com/libyal/libmodi/releases";
+    homepage = "https://github.com/libyal/libmodi/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b2c8a98fd5c8..2bf3533edb4d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5644,6 +5644,8 @@ self: super: with self; {
     inherit (pkgs) lzfse;
   };
 
+  libmodi-python = callPackage ../development/python-modules/libmodi-python { };
+
   libmodulemd = lib.pipe pkgs.libmodulemd [
     toPythonModule
     (p:
