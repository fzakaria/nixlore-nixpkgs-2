From: "Dzmitry Malyshau" <kvark@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] moz-phab: use substituteInPlace instead of a patch
Date: Wed, 17 Nov 2021 20:39:19 +0000
Message-ID: <146430.patch.cbfec29e810d@nixpkgs.nixlore.dev>
In-Reply-To: <146430@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430/commits/cbfec29e810db7d49221cd4e840df66c9fd9402d
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/moz-phab/default.nix         | 11 ++++++-----
 .../misc/moz-phab/relax-hglib-version.diff          | 13 -------------
 2 files changed, 6 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/applications/misc/moz-phab/relax-hglib-version.diff

diff --git a/pkgs/applications/misc/moz-phab/default.nix b/pkgs/applications/misc/moz-phab/default.nix
index 9666f974957a..886e06a382bd 100644
--- a/pkgs/applications/misc/moz-phab/default.nix
+++ b/pkgs/applications/misc/moz-phab/default.nix
@@ -20,11 +20,12 @@ buildPythonApplication rec {
     sha256 = "sha256-uKoMMSp5AIvB1qTRYAh7n1+2dDLneFbssfkfTTshfcs=";
   };
 
-  patches = [
-    # Relax python-hglib requirement
-    # https://phabricator.services.mozilla.com/D131618
-    ./relax-hglib-version.diff
-  ];
+  # Relax python-hglib requirement
+  # https://phabricator.services.mozilla.com/D131618
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "==" ">="
+  '';
 
   propagatedBuildInputs = [
     distro
diff --git a/pkgs/applications/misc/moz-phab/relax-hglib-version.diff b/pkgs/applications/misc/moz-phab/relax-hglib-version.diff
deleted file mode 100644
index 6d415242f465..000000000000
--- a/pkgs/applications/misc/moz-phab/relax-hglib-version.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/setup.py b/setup.py
---- a/setup.py
-+++ b/setup.py
-@@ -15,7 +15,7 @@
-     install_requires=[
-         "distro",
-         "glean-sdk>=36.0.0",
--        "python-hglib==2.6.1",
-+        "python-hglib>=2.6.2",
-         "sentry-sdk>=0.14.3",
-         "setuptools",
-     ],
-
