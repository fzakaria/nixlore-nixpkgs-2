From: "Jakob Leifhelm" <jakob.leifhelm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leftwm: Run postInstall for all binaries
Date: Wed, 02 Nov 2022 21:28:14 +0000
Message-ID: <199226.patch.27fdd00b4913@nixpkgs.nixlore.dev>
In-Reply-To: <199226@nixpkgs.nixlore.dev>
References: <199226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199226/commits/27fdd00b4913d199d53a54e9fe7fd3c4120726d1
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/leftwm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/leftwm/default.nix b/pkgs/applications/window-managers/leftwm/default.nix
index fe3e46f7b47a..e780e74e5db8 100644
--- a/pkgs/applications/window-managers/leftwm/default.nix
+++ b/pkgs/applications/window-managers/leftwm/default.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = rpathLibs;
 
   postInstall = ''
-    for p in $out/bin/leftwm*; do
+    for p in $out/bin/left*; do
       patchelf --set-rpath "${lib.makeLibraryPath rpathLibs}" $p
     done
   '';
