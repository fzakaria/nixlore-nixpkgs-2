From: "Ahren Stevens-Taylor" <AStevensTaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix(lint)
Date: Sun, 07 Aug 2022 12:15:10 +0000
Message-ID: <185542.patch.a416f28b8348@nixpkgs.nixlore.dev>
In-Reply-To: <185542@nixpkgs.nixlore.dev>
References: <185542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185542/commits/a416f28b83481a57bd4368b11c8a0035bd22bd58
X-GitHub-Login: AStevensTaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/cloudflare-warp/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/cloudflare-warp/default.nix b/pkgs/tools/networking/cloudflare-warp/default.nix
index 7ae5f777533a..5d2f672c94ac 100644
--- a/pkgs/tools/networking/cloudflare-warp/default.nix
+++ b/pkgs/tools/networking/cloudflare-warp/default.nix
@@ -28,7 +28,8 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     mv usr $out
-    cp -a lib $out && rm -rf lib
+    cp -a lib $out
+    rm -rf lib
     mv bin $out
 
     runHook postInstall
