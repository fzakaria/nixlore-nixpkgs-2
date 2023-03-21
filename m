From: "Thomas Le Duc" <dev@tleduc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leftwm: fix to also patchelf lefthk-worker
Date: Tue, 21 Mar 2023 11:23:45 +0000
Message-ID: <222338.patch.5484fa83730e@nixpkgs.nixlore.dev>
In-Reply-To: <222338@nixpkgs.nixlore.dev>
References: <222338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222338/commits/5484fa83730ea80f7ade8c0589777d52ce860b47
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41bb8eb30644c4a69156e914fb888916c88f6e81)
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
