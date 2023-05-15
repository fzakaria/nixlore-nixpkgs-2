From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/46] libsmraw-python: init at 20221028
Date: Mon, 15 May 2023 13:31:27 +0000
Message-ID: <232046.patch.2d6b9dc0cc31@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/2d6b9dc0cc3114c69f364cf53662bb9d0f91f5ed
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libsmraw-python/default.nix               | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/libsmraw-python/default.nix

diff --git a/pkgs/development/python-modules/libsmraw-python/default.nix b/pkgs/development/python-modules/libsmraw-python/default.nix
new file mode 100644
index 000000000000..2ca85f08e6b7
--- /dev/null
+++ b/pkgs/development/python-modules/libsmraw-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "libsmraw-python";
+
+  version = "20221028";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-g9Rfwie7+Q1aUmWnhc0ysscfh3ZCXpV0g0Gv1AM4cek=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libsmraw";
+    downloadPage = "https://github.com/libyal/libsmraw/releases";
+    homepage = "https://github.com/libyal/libsmraw/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1e43a82281de..7991bea99fea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5737,6 +5737,8 @@ self: super: with self; {
 
   libsmdev-python = callPackage ../development/python-modules/libsmdev-python { };
 
+  libsmraw-python = callPackage ../development/python-modules/libsmraw-python { };
+
   libsoundtouch = callPackage ../development/python-modules/libsoundtouch { };
 
   libthumbor = callPackage ../development/python-modules/libthumbor { };
