From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.jupytext: 1.14.1 -> 1.15.0
Date: Wed, 02 Aug 2023 15:23:32 +0000
Message-ID: <246804.patch.04dd5a8a3b1e@nixpkgs.nixlore.dev>
In-Reply-To: <246804@nixpkgs.nixlore.dev>
References: <246804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246804/commits/04dd5a8a3b1e34cd2c55042c4d1f6c08b92d9b96
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mwouts/jupytext/compare/refs/tags/v1.14.1...v1.15.0

Changelog: https://github.com/mwouts/jupytext/releases/tag/refs/tags/v1.15.0
---
 pkgs/development/python-modules/jupytext/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
index c8a3dad2c1e0..7dc97c8ff2da 100644
--- a/pkgs/development/python-modules/jupytext/default.nix
+++ b/pkgs/development/python-modules/jupytext/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , gitpython
 , isort
 , jupyter-client
@@ -20,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "jupytext";
-  version = "1.14.1";
+  version = "1.15.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.6";
@@ -29,16 +28,9 @@ buildPythonPackage rec {
     owner = "mwouts";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-DDF4aTLkhEl4xViYh/E0/y6swcwZ9KbeS0qKm+HdFz8=";
+    hash = "sha256-M4BoST18sf1C1lwhFkp4a0B3fc0VKerwuVEIfwkD7i0=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/mwouts/jupytext/commit/be9b65b03600227b737b5f10ea259a7cdb762b76.patch";
-      hash = "sha256-3klx8I+T560EVfsKe/FlrSjF6JzdKSCt6uhAW2cSwtc=";
-    })
-  ];
-
   buildInputs = [
     jupyter-packaging
     jupyterlab
