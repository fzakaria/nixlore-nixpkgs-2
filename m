From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/46] libscca-python: init at 20221027
Date: Mon, 15 May 2023 13:31:24 +0000
Message-ID: <232046.patch.47b766f9e2cd@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/47b766f9e2cd54cb310ebde4cfd345652920def5
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libscca-python/default.nix | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/libscca-python/default.nix

diff --git a/pkgs/development/python-modules/libscca-python/default.nix b/pkgs/development/python-modules/libscca-python/default.nix
new file mode 100644
index 000000000000..e98822f13ed3
--- /dev/null
+++ b/pkgs/development/python-modules/libscca-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libscca-python";
+
+  version = "20221027";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-vRM70TjuAKJ9Eehi/jtsnJaIVdMh+kA/VRDgcelXgrI=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libscca";
+    downloadPage = "https://github.com/libyal/libscca/releases";
+    homepage = "https://github.com/libyal/libscca/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ccbf6554214f..cfb78dc98295 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5710,6 +5710,7 @@ self: super: with self; {
 
   libregf-python = callPackage ../development/python-modules/libregf-python { };
 
+  libscca-python = callPackage ../development/python-modules/libscca-python { };
 
   libsixel = callPackage ../development/python-modules/libsixel {
     inherit (pkgs) libsixel;
