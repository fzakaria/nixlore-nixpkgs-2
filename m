From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hydrus-api: 4.0.0 -> 5.0.0
Date: Tue, 28 Feb 2023 16:34:41 +0000
Message-ID: <218835.patch.a06fd8262896@nixpkgs.nixlore.dev>
In-Reply-To: <218835@nixpkgs.nixlore.dev>
References: <218835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218835/commits/a06fd82628965121e2e4f84b3d1e0c1413351788
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hydrus-api/default.nix          | 14 ++++++++++----
 .../python-modules/hydrus-api/poetry-core.patch    | 10 ++++++++++
 2 files changed, 20 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/hydrus-api/poetry-core.patch

diff --git a/pkgs/development/python-modules/hydrus-api/default.nix b/pkgs/development/python-modules/hydrus-api/default.nix
index d9afe61a65e0..8e621e85ac4a 100644
--- a/pkgs/development/python-modules/hydrus-api/default.nix
+++ b/pkgs/development/python-modules/hydrus-api/default.nix
@@ -2,21 +2,27 @@
 , buildPythonPackage
 , pythonOlder
 , fetchPypi
+, poetry-core
 , requests
 }:
 
 buildPythonPackage rec {
   pname = "hydrus-api";
-  version = "4.0.0";
-  format = "setuptools";
+  version = "5.0.0";
+  format = "pyproject";
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-4by2TlZJIKElGgaof1w555ik2hUNbg16YekSWwICGmg=";
+    inherit version;
+    pname = "hydrus_api";
+    sha256 = "sha256-s6gS1rVcbg7hcE63hGdPhJCcgS4N4d58MpSrECAfe0U=";
   };
 
+  patches = [ ./poetry-core.patch ];
+
   disabled = pythonOlder "3.9";
 
+  nativeBuildInputs = [ poetry-core ];
+
   propagatedBuildInputs = [
     requests
   ];
diff --git a/pkgs/development/python-modules/hydrus-api/poetry-core.patch b/pkgs/development/python-modules/hydrus-api/poetry-core.patch
new file mode 100644
index 000000000000..f480953e926d
--- /dev/null
+++ b/pkgs/development/python-modules/hydrus-api/poetry-core.patch
@@ -0,0 +1,10 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index 95a716b..4cd0914 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -33,4 +33,4 @@ line_length = 120
+ 
+ [build-system]
+ requires = ["poetry>=0.12"]
+-build-backend = "poetry.masonry.api"
++build-backend = "poetry.core.masonry.api"
