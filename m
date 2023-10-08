From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.grappelli-safe: rename from grappelli_safe
Date: Sun, 08 Oct 2023 08:48:11 +0000
Message-ID: <259732.patch.57b1460b5fb3@nixpkgs.nixlore.dev>
In-Reply-To: <259732@nixpkgs.nixlore.dev>
References: <259732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259732/commits/57b1460b5fb31b27955a0075f4a154c66647b6da
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/grappelli-safe/default.nix | 35 +++++++++++++++++++
 .../python-modules/grappelli_safe/default.nix | 34 ------------------
 .../python-modules/mezzanine/default.nix      |  4 +--
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 39 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/development/python-modules/grappelli-safe/default.nix
 delete mode 100644 pkgs/development/python-modules/grappelli_safe/default.nix

diff --git a/pkgs/development/python-modules/grappelli-safe/default.nix b/pkgs/development/python-modules/grappelli-safe/default.nix
new file mode 100644
index 000000000000..b89833a58313
--- /dev/null
+++ b/pkgs/development/python-modules/grappelli-safe/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  version = "1.1.1";
+  pname = "grappelli-safe";
+
+  src = fetchPypi {
+    pname = "grappelli_safe";
+    inherit version;
+    sha256 = "ee34b3e2a3711498b1f8da3d9daa8a1239efdf255a212181742b6a5890fac039";
+  };
+
+  meta = with lib; {
+    description = "A snapshot of django-grappelli for the Mezzanine CMS";
+    longDescription = ''
+      grappelli_safe was created to provide a snapshot of the
+      Grappelli admin skin for Django, to be referenced as a
+      dependency for the Mezzanine CMS for Django.
+
+      At the time of grappelli_safe's creation, Grappelli was
+      incorrectly packaged on PyPI, and had also dropped compatibility
+      with Django 1.1 - grappelli_safe was therefore created to
+      address these specific issues.
+    '';
+    homepage = "https://github.com/stephenmcd/grappelli-safe";
+    downloadPage = "http://pypi.python.org/pypi/grappelli_safe/";
+    license = licenses.free;
+    maintainers = with maintainers; [ prikhi ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/development/python-modules/grappelli_safe/default.nix b/pkgs/development/python-modules/grappelli_safe/default.nix
deleted file mode 100644
index 33b4c437dde2..000000000000
--- a/pkgs/development/python-modules/grappelli_safe/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-}:
-
-buildPythonPackage rec {
-  version = "1.1.1";
-  pname = "grappelli_safe";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "ee34b3e2a3711498b1f8da3d9daa8a1239efdf255a212181742b6a5890fac039";
-  };
-
-  meta = with lib; {
-    description = "A snapshot of django-grappelli for the Mezzanine CMS";
-    longDescription = ''
-      grappelli_safe was created to provide a snapshot of the
-      Grappelli admin skin for Django, to be referenced as a
-      dependency for the Mezzanine CMS for Django.
-
-      At the time of grappelli_safe's creation, Grappelli was
-      incorrectly packaged on PyPI, and had also dropped compatibility
-      with Django 1.1 - grappelli_safe was therefore created to
-      address these specific issues.
-    '';
-    homepage = "https://github.com/stephenmcd/grappelli-safe";
-    downloadPage = "http://pypi.python.org/pypi/grappelli_safe/";
-    license = licenses.free;
-    maintainers = with maintainers; [ prikhi ];
-    platforms = platforms.unix;
-  };
-
-}
diff --git a/pkgs/development/python-modules/mezzanine/default.nix b/pkgs/development/python-modules/mezzanine/default.nix
index 46bf44bf8ad9..0b210e18d6d9 100644
--- a/pkgs/development/python-modules/mezzanine/default.nix
+++ b/pkgs/development/python-modules/mezzanine/default.nix
@@ -8,7 +8,7 @@
 , fetchPypi
 , filebrowser_safe
 , future
-, grappelli_safe
+, grappelli-safe
 , isPyPy
 , pep8
 , pillow
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     django-contrib-comments
     filebrowser_safe
     future
-    grappelli_safe
+    grappelli-safe
     pillow
     pytz
     requests
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 74e3d05a3bb2..32d730a3b90f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -164,6 +164,7 @@ mapAliases ({
   gpyopt = throw "gpyopt was remove because it's been archived upstream"; # added 2023-06-07
   graphite_api = throw "graphite_api was removed, because it is no longer maintained"; # added 2022-07-10
   graphite_beacon = throw "graphite_beacon was removed, because it is no longer maintained"; # added 2022-07-09
+  grappelli_safe = grappelli-safe; # added 2023-10-08
   grpc_google_iam_v1 = grpc-google-iam-v1; # added 2021-08-21
   ha-av = throw "ha-av was removed, because it is no longer maintained"; # added 2022-04-06
   HAP-python = hap-python; # added 2021-06-01
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8768daa8771e..87b0d4a66a0c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4691,7 +4691,7 @@ self: super: with self; {
     inherit (pkgs) graphviz;
   };
 
-  grappelli_safe = callPackage ../development/python-modules/grappelli_safe { };
+  grappelli-safe = callPackage ../development/python-modules/grappelli-safe { };
 
   graspologic = callPackage ../development/python-modules/graspologic { };
 
