From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] electron-cash: patch to remove qdarkstyle version pin
Date: Fri, 18 Feb 2022 11:53:23 +0000
Message-ID: <160607.patch.8d0aa028e166@nixpkgs.nixlore.dev>
In-Reply-To: <160607@nixpkgs.nixlore.dev>
References: <160607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160607/commits/8d0aa028e1665196e6c8643eae1fbf9fae33e9f4
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electron-cash/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/electron-cash/default.nix b/pkgs/applications/misc/electron-cash/default.nix
index 93973d1052c5..3f47039359b0 100644
--- a/pkgs/applications/misc/electron-cash/default.nix
+++ b/pkgs/applications/misc/electron-cash/default.nix
@@ -12,6 +12,14 @@ python3Packages.buildPythonApplication rec {
     sha256 = "sha256-/5b9V1m7hBI6qsLr1/nE9bWj2SPX9SmdlzzFqS3Nc6Q=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "relax-qdarkstyle-version-bound.patch";
+      url = "https://github.com/Electron-Cash/Electron-Cash/pull/2396.patch";
+      sha256 = "sha256-r4c1E4ZPYNmuYLhreJjjEk5MlYUzvzN67Oo35jMnYEc=";
+    })
+  ];
+
   propagatedBuildInputs = with python3Packages; [
     # requirements
     pyaes
@@ -47,9 +55,6 @@ python3Packages.buildPythonApplication rec {
   nativeBuildInputs = [ wrapQtAppsHook ];
 
   postPatch = ''
-    substituteInPlace contrib/requirements/requirements.txt \
-      --replace "qdarkstyle==2.6.8" "qdarkstyle<3"
-
     substituteInPlace setup.py \
       --replace "(share_dir" "(\"share\""
   '';
