From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] portmod: 2.1.0 -> 2.4.2
Date: Sun, 06 Nov 2022 18:25:00 +0000
Message-ID: <199879.patch.812dd1d41888@nixpkgs.nixlore.dev>
In-Reply-To: <199879@nixpkgs.nixlore.dev>
References: <199879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199879/commits/812dd1d418887c6f50b311f02252e47c904ccbff
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/portmod/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/portmod/default.nix b/pkgs/games/portmod/default.nix
index 27e00a746486..bc0ebbc479f2 100644
--- a/pkgs/games/portmod/default.nix
+++ b/pkgs/games/portmod/default.nix
@@ -3,20 +3,20 @@
 , jre, makeWrapper, tr-patcher, tes3cmd, openmw }:
 
 let
-  version = "2.1.0";
+  version = "2.4.2";
 
   src = fetchFromGitLab {
     owner = "portmod";
     repo = "Portmod";
     rev = "v${version}";
-    sha256 = "sha256-b/ENApFovMPNUMbJhwY+TZCnSzpr1e/IKJ/5XAGTQjE=";
+    sha256 = "sha256-zD2DfuHu0tRzO0fYKiB8MOQvxJWDfpXFTwvidx6LOC8==";
   };
 
   portmod-rust = rustPlatform.buildRustPackage rec {
     inherit src version;
     pname = "portmod-rust";
 
-    cargoHash = "sha256-3EfMMpSWSYsB3nXaoGGDuKQ9duyCKzbrT6oeATnzqLE=";
+    cargoHash = "sha256-fVazs5+/d9b90FOh45lPQdCCRnR3Co9KfaOllSk8WJw=";
 
     nativeBuildInputs = [ python3Packages.python ];
 
@@ -84,6 +84,8 @@ python3Packages.buildPythonApplication rec {
     "test_sync"
     "test_manifest"
     "test_add_repo"
+    "test_scan_sources"
+    "test_unpack"
   ];
 
   # for some reason, installPhase doesn't copy the compiled binary
