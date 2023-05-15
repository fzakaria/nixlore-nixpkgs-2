From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/46] libluksde-python: init at 20221103
Date: Mon, 15 May 2023 13:31:17 +0000
Message-ID: <232046.patch.5ee39b7421d3@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/5ee39b7421d3ac8911ac24033e45a53107f9aa4d
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libluksde-python/default.nix              | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libluksde-python/default.nix

diff --git a/pkgs/development/python-modules/libluksde-python/default.nix b/pkgs/development/python-modules/libluksde-python/default.nix
new file mode 100644
index 000000000000..f386cf1f868e
--- /dev/null
+++ b/pkgs/development/python-modules/libluksde-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libluksde-python";
+
+  version = "20221103";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-gPpmClunyK3QE889K30TK/gX2uGbVHQ3sjSWq67B5fY=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libluksde";
+    downloadPage = "https://github.com/libyal/libluksde/releases";
+    homepage = "https://github.com/libyal/libluksde/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4c1447349103..b2c8a98fd5c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5638,6 +5638,8 @@ self: super: with self; {
 
   liblnk-python = callPackage ../development/python-modules/liblnk-python { };
 
+  libluksde-python = callPackage ../development/python-modules/libluksde-python { };
+
   liblzfse = callPackage ../development/python-modules/liblzfse {
     inherit (pkgs) lzfse;
   };
