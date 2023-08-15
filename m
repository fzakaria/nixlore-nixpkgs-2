From: =?utf-8?q?Tarc=C3=ADsio_Genaro_Rodrigues?= <tarcisio.genaro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "ncdu: 2.2.2 -> 2.3"
Date: Tue, 15 Aug 2023 19:42:34 +0000
Message-ID: <249380.patch.e0adec00c4fb@nixpkgs.nixlore.dev>
In-Reply-To: <249380@nixpkgs.nixlore.dev>
References: <249380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249380/commits/e0adec00c4fb8abdee60e045116a628f870e72a7
X-GitHub-Login: tarc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0b6d395909219e21fbd55dd6b321fc1f06a424ab.
---
 pkgs/tools/misc/ncdu/default.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/misc/ncdu/default.nix b/pkgs/tools/misc/ncdu/default.nix
index 2f8f938051bf..8e66e775c1fc 100644
--- a/pkgs/tools/misc/ncdu/default.nix
+++ b/pkgs/tools/misc/ncdu/default.nix
@@ -2,39 +2,32 @@
 , stdenv
 , fetchurl
 , ncurses
-, zig_0_11
-, installShellFiles
+, zig_0_10
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ncdu";
-  version = "2.3";
+  version = "2.2.2";
 
   src = fetchurl {
     url = "https://dev.yorhel.nl/download/ncdu-${finalAttrs.version}.tar.gz";
-    hash = "sha256-u84dHHDxJHZxvk6iE12MUs0ppwivXtYs7Np9xqgACjw=";
+    hash = "sha256-kNkgAk51Ixi0aXds5X4Ds8cC1JMprZglruqzbDur+ZM=";
   };
 
   nativeBuildInputs = [
-    zig_0_11.hook
-    installShellFiles
+    zig_0_10.hook
   ];
 
   buildInputs = [
     ncurses
   ];
 
-  postInstall = ''
-    installManPage ncdu.1
-  '';
-
   meta = {
     homepage = "https://dev.yorhel.nl/ncdu";
     description = "Disk usage analyzer with an ncurses interface";
     changelog = "https://dev.yorhel.nl/ncdu/changes2";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pSub rodrgz ];
-    inherit (zig_0_11.meta) platforms;
-    mainProgram = "ncdu";
+    inherit (zig_0_10.meta) platforms;
   };
 })
