From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.supervise-api: refactor
Date: Wed, 11 Oct 2023 04:37:21 +0000
Message-ID: <260353.patch.3f232237fd7b@nixpkgs.nixlore.dev>
In-Reply-To: <260353@nixpkgs.nixlore.dev>
References: <260353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260353/commits/3f232237fd7b45ec09a1dcc5dea8899a1b116bdb
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/supervise-api/default.nix  | 34 +++++++++++--------
 .../supervise-api/supervise-path.patch        | 15 --------
 2 files changed, 19 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/development/python-modules/supervise-api/supervise-path.patch

diff --git a/pkgs/development/python-modules/supervise-api/default.nix b/pkgs/development/python-modules/supervise-api/default.nix
index 7617923d1472..3bd223127a7d 100644
--- a/pkgs/development/python-modules/supervise-api/default.nix
+++ b/pkgs/development/python-modules/supervise-api/default.nix
@@ -3,39 +3,43 @@
 , fetchPypi
 , substituteAll
 , supervise
-, isPy3k
-, whichcraft
-, util-linux
+, setuptools
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "supervise-api";
   version = "0.6.0";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "supervise_api";
     inherit version;
-    sha256 = "1230f42294910e83421b7d3b08a968d27d510a4a709e966507ed70db5da1b9de";
+    hash = "sha256-EjD0IpSRDoNCG307CKlo0n1RCkpwnpZlB+1w212hud4=";
   };
 
-  patches = [
-    (substituteAll {
-      src = ./supervise-path.patch;
-      inherit supervise;
-    })
-  ];
+  postPatch = ''
+    substituteInPlace supervise_api/supervise.py \
+      --replace 'which("supervise")' '"${supervise}/bin/supervise"'
+  '';
 
-  # In the git repo, supervise_api lives inside a python subdir
-  patchFlags = [ "-p2" ];
+  nativeBuildInputs = [
+    setuptools
+  ];
 
-  propagatedBuildInputs = lib.optional (!isPy3k) whichcraft;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
-  nativeCheckInputs = [ util-linux ];
+  pythonImportsCheck = [
+    "supervise_api"
+  ];
 
   meta = {
     description = "An API for running processes safely and securely";
     homepage = "https://github.com/catern/supervise";
-    license = lib.licenses.lgpl3;
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ catern ];
   };
 }
diff --git a/pkgs/development/python-modules/supervise-api/supervise-path.patch b/pkgs/development/python-modules/supervise-api/supervise-path.patch
deleted file mode 100644
index c5538ddc26e2..000000000000
--- a/pkgs/development/python-modules/supervise-api/supervise-path.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/python/supervise_api/supervise.py b/python/supervise_api/supervise.py
-index 497d3ea..be57e35 100644
---- a/python/supervise_api/supervise.py
-+++ b/python/supervise_api/supervise.py
-@@ -41,9 +41,7 @@ try:
- except:
-     from whichcraft import which
- 
--supervise_utility_location = which("supervise")
--if not supervise_utility_location:
--    raise FileNotFoundError(errno.ENOENT, "Executable not found in PATH", "supervise")
-+supervise_utility_location = '@supervise@/bin/supervise'
- 
- 
- def ignore_sigchld():
