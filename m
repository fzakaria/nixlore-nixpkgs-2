From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eggnog-mapper: fix darwin build
Date: Fri, 09 Jun 2023 16:45:31 +0000
Message-ID: <236882.patch.2be80b936869@nixpkgs.nixlore.dev>
In-Reply-To: <236882@nixpkgs.nixlore.dev>
References: <236882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236882/commits/2be80b93686944db1cfe848d45d123af190b54b8
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/eggnog-mapper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/biology/eggnog-mapper/default.nix b/pkgs/applications/science/biology/eggnog-mapper/default.nix
index d7bba930abca..ead6983d5e6a 100644
--- a/pkgs/applications/science/biology/eggnog-mapper/default.nix
+++ b/pkgs/applications/science/biology/eggnog-mapper/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , autoPatchelfHook
 , fetchFromGitHub
 , python3Packages
@@ -23,7 +24,7 @@ python3Packages.buildPythonApplication rec {
       --replace "==" ">="
   '';
 
-  nativeBuildInputs = [
+  nativeBuildInputs = lib.optionals stdenv.isLinux [
     autoPatchelfHook
   ];
 
@@ -46,9 +47,8 @@ python3Packages.buildPythonApplication rec {
 
   meta = with lib; {
     description = "Fast genome-wide functional annotation through orthology assignment";
-    license = licenses.gpl2;
+    license = licenses.agpl3Only;
     homepage = "https://github.com/eggnogdb/eggnog-mapper/wiki";
     maintainers = with maintainers; [ luispedro ];
-    platforms = platforms.all;
   };
 }
