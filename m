From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python310Packages.pyramid-exclog: rename from pyramid_exclog
Date: Wed, 23 Aug 2023 15:25:16 +0000
Message-ID: <250999.patch.9520a3344b57@nixpkgs.nixlore.dev>
In-Reply-To: <250999@nixpkgs.nixlore.dev>
References: <250999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250999/commits/9520a3344b57db944d2feb99605702fd99ce4a98
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyramid-exclog/default.nix | 28 +++++++++++++++++++
 .../python-modules/pyramid_exclog/default.nix | 27 ------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 30 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyramid-exclog/default.nix
 delete mode 100644 pkgs/development/python-modules/pyramid_exclog/default.nix

diff --git a/pkgs/development/python-modules/pyramid-exclog/default.nix b/pkgs/development/python-modules/pyramid-exclog/default.nix
new file mode 100644
index 0000000000000..c54ff94ff1670
--- /dev/null
+++ b/pkgs/development/python-modules/pyramid-exclog/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pyramid
+}:
+
+buildPythonPackage rec {
+  pname = "pyramid-exclog";
+  version = "1.1";
+
+  src = fetchPypi {
+    pname = "pyramid_exclog";
+    inherit version;
+    hash = "sha256-Tl2rYH/GifNfB9w4nG9UIqAQz0O6kujCED/4iZnPKDw=";
+  };
+
+  propagatedBuildInputs = [ pyramid ];
+
+  pythonImportsCheck = [ "pyramid_exclog" ];
+
+  meta = with lib; {
+    description = "A package which logs to a Python logger when an exception is raised by a Pyramid application";
+    homepage = "https://docs.pylonsproject.org/";
+    license = licenses.bsd0;
+    maintainers = with maintainers; [ domenkozar ];
+  };
+
+}
diff --git a/pkgs/development/python-modules/pyramid_exclog/default.nix b/pkgs/development/python-modules/pyramid_exclog/default.nix
deleted file mode 100644
index 61a95bae84e2f..0000000000000
--- a/pkgs/development/python-modules/pyramid_exclog/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pyramid
-}:
-
-buildPythonPackage rec {
-  pname = "pyramid_exclog";
-  version = "1.1";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Tl2rYH/GifNfB9w4nG9UIqAQz0O6kujCED/4iZnPKDw=";
-  };
-
-  propagatedBuildInputs = [ pyramid ];
-
-  pythonImportsCheck = [ "pyramid_exclog" ];
-
-  meta = with lib; {
-    description = "A package which logs to a Python logger when an exception is raised by a Pyramid application";
-    homepage = "https://docs.pylonsproject.org/";
-    license = licenses.bsd0;
-    maintainers = with maintainers; [ domenkozar ];
-  };
-
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ac55232dec383..0283dbaabd9e7 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -280,6 +280,7 @@ mapAliases ({
   pyqt4 = throw "pyqt4 has been removed, because it depended on the long EOL qt4"; # added 2022-06-09
   pyramid_beaker = pyramid-beaker; # added 2023-08-23
   pyramid_chameleon = pyramid-chameleon; # added 2023-08-23
+  pyramid_exclog = pyramid-exclog; # added 2023-08-24
   pyramid_hawkauth = throw "pyramid_hawkauth has been removed because it is no longer maintained"; # added 2023-02-2
   pyramid_jinja2 = pyramid-jinja2; # added 2023-06-06
   pyreadability = readability-lxml; # added 2022-05-24
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e199a3d4873cf..28971e5aa7de4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10684,7 +10684,7 @@ self: super: with self; {
 
   pyramid-chameleon = callPackage ../development/python-modules/pyramid-chameleon { };
 
-  pyramid_exclog = callPackage ../development/python-modules/pyramid_exclog { };
+  pyramid-exclog = callPackage ../development/python-modules/pyramid-exclog { };
 
   pyramid-jinja2 = callPackage ../development/python-modules/pyramid-jinja2 { };
 
