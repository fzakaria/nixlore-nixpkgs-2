From: =?utf-8?q?Ma=C3=ABlys_Bras_de_fer?= <mae.bdf@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dockapps.wmsm-app: Avoid segfault in build
Date: Sun, 28 Nov 2021 16:43:49 +0000
Message-ID: <147731.patch.55d436b1e7f2@nixpkgs.nixlore.dev>
In-Reply-To: <147731@nixpkgs.nixlore.dev>
References: <147731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147731/commits/55d436b1e7f280f8b072758696c28c30dadde853
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #129705
---
 .../window-managers/windowmaker/dockapps/wmsm-app.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/windowmaker/dockapps/wmsm-app.nix b/pkgs/applications/window-managers/windowmaker/dockapps/wmsm-app.nix
index c201c55dcea5..225e44c21ced 100644
--- a/pkgs/applications/window-managers/windowmaker/dockapps/wmsm-app.nix
+++ b/pkgs/applications/window-managers/windowmaker/dockapps/wmsm-app.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
 
-  preInstall = ''
+  installPhase = ''
     runHook preInstall
     install -d ${placeholder "out"}/bin
     runHook postInstall
