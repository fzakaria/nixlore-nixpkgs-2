From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/46] libsmdev-python: init at 20221028
Date: Mon, 15 May 2023 13:31:26 +0000
Message-ID: <232046.patch.01bb36e87eb9@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/01bb36e87eb96b91e1e971e830930721297af0a1
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libsmdev-python/default.nix               | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libsmdev-python/default.nix

diff --git a/pkgs/development/python-modules/libsmdev-python/default.nix b/pkgs/development/python-modules/libsmdev-python/default.nix
new file mode 100644
index 000000000000..86c3f6baa18e
--- /dev/null
+++ b/pkgs/development/python-modules/libsmdev-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libsmdev-python";
+
+  version = "20221028";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-7UYGsw/udeXdQozYSiqPUPEyGQhYPoC3yQlrmmYJUb0=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libsmdev";
+    downloadPage = "https://github.com/libyal/libsmdev/releases";
+    homepage = "https://github.com/libyal/libsmdev/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 90f1d42ec137..1e43a82281de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5735,6 +5735,8 @@ self: super: with self; {
     (p: p.py)
   ];
 
+  libsmdev-python = callPackage ../development/python-modules/libsmdev-python { };
+
   libsoundtouch = callPackage ../development/python-modules/libsoundtouch { };
 
   libthumbor = callPackage ../development/python-modules/libthumbor { };
