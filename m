From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python310Packages.pyramid-beaker: rename from pyramid_beaker
Date: Wed, 23 Aug 2023 15:25:14 +0000
Message-ID: <250999.patch.7b3d58a5d239@nixpkgs.nixlore.dev>
In-Reply-To: <250999@nixpkgs.nixlore.dev>
References: <250999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250999/commits/7b3d58a5d23909c6f7a4064e99a9544d3be09b2a
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyramid-beaker/default.nix | 29 +++++++++++++++++++
 .../python-modules/pyramid_beaker/default.nix | 28 ------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 31 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyramid-beaker/default.nix
 delete mode 100644 pkgs/development/python-modules/pyramid_beaker/default.nix

diff --git a/pkgs/development/python-modules/pyramid-beaker/default.nix b/pkgs/development/python-modules/pyramid-beaker/default.nix
new file mode 100644
index 0000000000000..4a9fd61f26163
--- /dev/null
+++ b/pkgs/development/python-modules/pyramid-beaker/default.nix
@@ -0,0 +1,29 @@
+{ lib, buildPythonPackage, fetchPypi, pytest, beaker, pyramid }:
+
+buildPythonPackage rec {
+  pname = "pyramid-beaker";
+  version = "0.8";
+
+  src = fetchPypi {
+    pname = "pyramid_beaker";
+    inherit version;
+    sha256 = "0hflx3qkcdml1mwpq53sz46s7jickpfn0zy0ns2c7j445j66bp3p";
+  };
+
+  checkPhase = ''
+    # https://github.com/Pylons/pyramid_beaker/issues/29
+    py.test -k 'not test_includeme' pyramid_beaker/tests.py
+  '';
+
+  nativeCheckInputs = [ pytest ];
+
+  propagatedBuildInputs = [ beaker pyramid ];
+
+  meta = with lib; {
+    description = "Beaker session factory backend for Pyramid";
+    homepage = "https://docs.pylonsproject.org/projects/pyramid_beaker/en/latest/";
+    # idk, see https://github.com/Pylons/pyramid_beaker/blob/master/LICENSE.txt
+    # license = licenses.mpl20;
+    maintainers = with maintainers; [ domenkozar ];
+  };
+}
diff --git a/pkgs/development/python-modules/pyramid_beaker/default.nix b/pkgs/development/python-modules/pyramid_beaker/default.nix
deleted file mode 100644
index 494a8e0c0bfbe..0000000000000
--- a/pkgs/development/python-modules/pyramid_beaker/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, pytest, beaker, pyramid }:
-
-buildPythonPackage rec {
-  pname = "pyramid_beaker";
-  version = "0.8";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0hflx3qkcdml1mwpq53sz46s7jickpfn0zy0ns2c7j445j66bp3p";
-  };
-
-  checkPhase = ''
-    # https://github.com/Pylons/pyramid_beaker/issues/29
-    py.test -k 'not test_includeme' pyramid_beaker/tests.py
-  '';
-
-  nativeCheckInputs = [ pytest ];
-
-  propagatedBuildInputs = [ beaker pyramid ];
-
-  meta = with lib; {
-    description = "Beaker session factory backend for Pyramid";
-    homepage = "https://docs.pylonsproject.org/projects/pyramid_beaker/en/latest/";
-    # idk, see https://github.com/Pylons/pyramid_beaker/blob/master/LICENSE.txt
-    # license = licenses.mpl20;
-    maintainers = with maintainers; [ domenkozar ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 32cf95500d49d..718ef80d09cea 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -278,6 +278,7 @@ mapAliases ({
   pymssql = throw "pymssql has been abandoned upstream."; # added 2020-05-04
   PyMVGLive = pymvglive; # added 2023-02-19
   pyqt4 = throw "pyqt4 has been removed, because it depended on the long EOL qt4"; # added 2022-06-09
+  pyramid_beaker = pyramid-beaker; # added 2023-08-23
   pyramid_hawkauth = throw "pyramid_hawkauth has been removed because it is no longer maintained"; # added 2023-02-2
   pyramid_jinja2 = pyramid-jinja2; # added 2023-06-06
   pyreadability = readability-lxml; # added 2022-05-24
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ba8343498cf25..d166e607ddaed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10678,7 +10678,7 @@ self: super: with self; {
 
   pyrainbird = callPackage ../development/python-modules/pyrainbird { };
 
-  pyramid_beaker = callPackage ../development/python-modules/pyramid_beaker { };
+  pyramid-beaker = callPackage ../development/python-modules/pyramid-beaker { };
 
   pyramid = callPackage ../development/python-modules/pyramid { };
 
