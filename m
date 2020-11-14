From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.gradient: init at 1.3.0
Date: Sat, 14 Nov 2020 21:10:13 +0000
Message-ID: <103841.patch.bcc10b051d1c@nixpkgs.nixlore.dev>
In-Reply-To: <103841@nixpkgs.nixlore.dev>
References: <103841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103841/commits/bcc10b051d1c45ea0edab740d0ea61998c32a5db
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paperspace cli tool has been renamed to gradient upstream
This commit reflects the change
---
 .../python-modules/gradient/default.nix       | 39 +++++++++++++++++++
 .../python-modules/paperspace/default.nix     | 31 ---------------
 pkgs/top-level/python-packages.nix            |  4 +-
 3 files changed, 41 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/python-modules/gradient/default.nix
 delete mode 100644 pkgs/development/python-modules/paperspace/default.nix

diff --git a/pkgs/development/python-modules/gradient/default.nix b/pkgs/development/python-modules/gradient/default.nix
new file mode 100644
index 000000000000..d652d42b9ac6
--- /dev/null
+++ b/pkgs/development/python-modules/gradient/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchPypi, buildPythonPackage, halo
+, boto3, requests, gradient_statsd, terminaltables
+, click-completion , click-didyoumean, click-help-colors
+, colorama, requests_toolbelt, gradient-utils, progressbar2
+, websocket_client, pyyaml, marshmallow2, attrs
+}:
+
+buildPythonPackage rec {
+  pname = "gradient";
+  version = "1.3.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "zzsKTl4UZMFvJ+k4mgY3LmXSaupMTJsbzisXsT7ba9Q=";
+  };
+
+  prePatch = ''
+    substituteInPlace setup.py \
+      --replace "attrs<=19" "attrs" \
+      --replace "colorama==0.4.3" "colorama"
+  '';
+
+  propagatedBuildInputs = [ boto3 requests gradient_statsd terminaltables
+    click-completion click-didyoumean click-help-colors requests_toolbelt
+    colorama gradient-utils progressbar2 halo websocket_client pyyaml
+    marshmallow2 attrs
+  ];
+
+  # Tests are broken
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Python API for Paperspace Cloud";
+    homepage    = "https://paperspace.com";
+    license     = licenses.isc;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ thoughtpolice ];
+  };
+}
diff --git a/pkgs/development/python-modules/paperspace/default.nix b/pkgs/development/python-modules/paperspace/default.nix
deleted file mode 100644
index fad394a5339b..000000000000
--- a/pkgs/development/python-modules/paperspace/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchPypi, buildPythonPackage
-, boto3, requests, gradient_statsd, terminaltables
-, click-completion , click-didyoumean, click-help-colors
-, colorama, requests_toolbelt, gradient_sdk, progressbar2
-}:
-
-buildPythonPackage rec {
-  pname = "paperspace";
-  version = "0.2.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "7959305128fea6da8ca0cdc528783a89859dacb9b54bf8eb89fd04a518872191";
-  };
-
-  propagatedBuildInputs = [ boto3 requests gradient_statsd terminaltables
-    click-completion click-didyoumean click-help-colors requests_toolbelt
-    colorama gradient_sdk progressbar2
-  ];
-
-  # tries to use /homeless-shelter to mimic container usage, etc
-  doCheck = false;
-
-  meta = with stdenv.lib; {
-    description = "Python API for Paperspace Cloud";
-    homepage    = "https://paperspace.com";
-    license     = licenses.isc;
-    platforms   = platforms.unix;
-    maintainers = with maintainers; [ thoughtpolice ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13f0edd44005..e7801e0355f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2607,6 +2607,8 @@ in {
 
   gpyopt = callPackage ../development/python-modules/gpyopt { };
 
+  gradient = callPackage ../development/python-modules/gradient { };
+
   gradient-utils = callPackage ../development/python-modules/gradient-utils { };
 
   gradient_statsd = callPackage ../development/python-modules/gradient_statsd { };
@@ -4444,8 +4446,6 @@ in {
 
   papermill = callPackage ../development/python-modules/papermill { };
 
-  paperspace = callPackage ../development/python-modules/paperspace { };
-
   openpaperwork-core = callPackage ../applications/office/paperwork/openpaperwork-core.nix { };
   openpaperwork-gtk = callPackage ../applications/office/paperwork/openpaperwork-gtk.nix { };
   paperwork-backend = callPackage ../applications/office/paperwork/paperwork-backend.nix { };
