From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/46] libsigscan-python: init at 20230109
Date: Mon, 15 May 2023 13:31:25 +0000
Message-ID: <232046.patch.b6d0b7cf4056@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/b6d0b7cf405612a6bf687bd26d23df63148a7f5c
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libsigscan-python/default.nix             | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libsigscan-python/default.nix

diff --git a/pkgs/development/python-modules/libsigscan-python/default.nix b/pkgs/development/python-modules/libsigscan-python/default.nix
new file mode 100644
index 000000000000..e544e2234104
--- /dev/null
+++ b/pkgs/development/python-modules/libsigscan-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libsigscan-python";
+
+  version = "20230109";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-T6Da1vG5gl+LGQmfuAP7wjnMpBCNo5hkA8bzmGvx/2M=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libsigscan";
+    downloadPage = "https://github.com/libyal/libsigscan/releases";
+    homepage = "https://github.com/libyal/libsigscan/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cfb78dc98295..90f1d42ec137 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5712,6 +5712,8 @@ self: super: with self; {
 
   libscca-python = callPackage ../development/python-modules/libscca-python { };
 
+  libsigscan-python = callPackage ../development/python-modules/libsigscan-python { };
+
   libsixel = callPackage ../development/python-modules/libsixel {
     inherit (pkgs) libsixel;
   };
