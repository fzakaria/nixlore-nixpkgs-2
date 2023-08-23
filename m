From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python310Packages.pyramid-mako: rename from pyramid_mako
Date: Wed, 23 Aug 2023 15:25:17 +0000
Message-ID: <250999.patch.20d20c162a23@nixpkgs.nixlore.dev>
In-Reply-To: <250999@nixpkgs.nixlore.dev>
References: <250999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250999/commits/20d20c162a234c12dcfb3c5a390922fcf4d1c62d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypugjs/default.nix        |  4 +-
 .../python-modules/pyramid-mako/default.nix   | 37 +++++++++++++++++++
 .../python-modules/pyramid_mako/default.nix   | 37 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 41 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyramid-mako/default.nix
 delete mode 100644 pkgs/development/python-modules/pyramid_mako/default.nix

diff --git a/pkgs/development/python-modules/pypugjs/default.nix b/pkgs/development/python-modules/pypugjs/default.nix
index 9590b7d07b905..cf2a413a04d25 100644
--- a/pkgs/development/python-modules/pypugjs/default.nix
+++ b/pkgs/development/python-modules/pypugjs/default.nix
@@ -7,7 +7,7 @@
 , mako
 , nose
 , pyramid
-, pyramid_mako
+, pyramid-mako
 , pytestCheckHook
 , six
 , tornado
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     nose
     tornado
     pyramid
-    pyramid_mako
+    pyramid-mako
     pytestCheckHook
   ];
 
diff --git a/pkgs/development/python-modules/pyramid-mako/default.nix b/pkgs/development/python-modules/pyramid-mako/default.nix
new file mode 100644
index 0000000000000..d55eee1a37f33
--- /dev/null
+++ b/pkgs/development/python-modules/pyramid-mako/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, fetchpatch
+, webtest
+, pyramid
+, mako
+}:
+
+buildPythonPackage rec {
+  pname = "pyramid-mako";
+  version = "1.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0066c863441f1c3ddea60cee1ccc50d00a91a317a8052ca44131da1a12a840e2";
+  };
+
+  patches = [
+    # Fix tests with pyramid >= 2.0
+    # https://github.com/Pylons/pyramid_mako/pull/54
+    (fetchpatch {
+      url = "https://github.com/Pylons/pyramid_mako/commit/c0f9e7e0146a7f94e35a9401b1519ac8b7765f5b.patch";
+      sha256 = "15swfm0a07bdl32s85426rmjh72jwfasjcrl849ppg035z75q9fx";
+    })
+  ];
+
+  buildInputs = [ webtest ];
+  propagatedBuildInputs = [ pyramid mako ];
+
+  meta = with lib; {
+    homepage = "https://github.com/Pylons/pyramid_mako";
+    description = "Mako template bindings for the Pyramid web framework";
+    license = licenses.bsd0;
+    maintainers = with maintainers; [];
+  };
+}
diff --git a/pkgs/development/python-modules/pyramid_mako/default.nix b/pkgs/development/python-modules/pyramid_mako/default.nix
deleted file mode 100644
index be9c76eeb8824..0000000000000
--- a/pkgs/development/python-modules/pyramid_mako/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, fetchpatch
-, webtest
-, pyramid
-, mako
-}:
-
-buildPythonPackage rec {
-  pname = "pyramid_mako";
-  version = "1.1.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0066c863441f1c3ddea60cee1ccc50d00a91a317a8052ca44131da1a12a840e2";
-  };
-
-  patches = [
-    # Fix tests with pyramid >= 2.0
-    # https://github.com/Pylons/pyramid_mako/pull/54
-    (fetchpatch {
-      url = "https://github.com/Pylons/pyramid_mako/commit/c0f9e7e0146a7f94e35a9401b1519ac8b7765f5b.patch";
-      sha256 = "15swfm0a07bdl32s85426rmjh72jwfasjcrl849ppg035z75q9fx";
-    })
-  ];
-
-  buildInputs = [ webtest ];
-  propagatedBuildInputs = [ pyramid mako ];
-
-  meta = with lib; {
-    homepage = "https://github.com/Pylons/pyramid_mako";
-    description = "Mako template bindings for the Pyramid web framework";
-    license = licenses.bsd0;
-    maintainers = with maintainers; [];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 0283dbaabd9e7..ffd6e0d786ea5 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -283,6 +283,7 @@ mapAliases ({
   pyramid_exclog = pyramid-exclog; # added 2023-08-24
   pyramid_hawkauth = throw "pyramid_hawkauth has been removed because it is no longer maintained"; # added 2023-02-2
   pyramid_jinja2 = pyramid-jinja2; # added 2023-06-06
+  pyramid_mako = pyramid-mako; # added 2023-08-24
   pyreadability = readability-lxml; # added 2022-05-24
   pyres = throw "pyres has been removed, since it is abandoned and broken"; # added 2023-06-20
   pyroute2-core = throw "pyroute2 migrated back to a single package scheme in version 0.7.1"; # added 2022-07-16
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28971e5aa7de4..4e5383a93a004 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10688,7 +10688,7 @@ self: super: with self; {
 
   pyramid-jinja2 = callPackage ../development/python-modules/pyramid-jinja2 { };
 
-  pyramid_mako = callPackage ../development/python-modules/pyramid_mako { };
+  pyramid-mako = callPackage ../development/python-modules/pyramid-mako { };
 
   pyramid_multiauth = callPackage ../development/python-modules/pyramid_multiauth { };
 
