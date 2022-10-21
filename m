From: "Thomas Le Duc" <dev@tleduc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leftwm: fix to also patchelf lefthk-worker
Date: Fri, 21 Oct 2022 05:09:30 +0000
Message-ID: <197018.patch.41bb8eb30644@nixpkgs.nixlore.dev>
In-Reply-To: <197018@nixpkgs.nixlore.dev>
References: <197018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197018/commits/41bb8eb30644c4a69156e914fb888916c88f6e81
X-GitHub-Login: thled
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
