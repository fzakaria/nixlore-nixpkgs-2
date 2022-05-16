From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] surelog: keep pkg in lib/surelog
Date: Mon, 16 May 2022 04:46:25 +0000
Message-ID: <173225.patch.83a307617742@nixpkgs.nixlore.dev>
In-Reply-To: <173225@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225/commits/83a3076177429d0516c8ca72ca3fd87cc27e0af4
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/surelog/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
index 976194fbef94..ab82fe9f7480 100644
--- a/pkgs/applications/science/logic/surelog/default.nix
+++ b/pkgs/applications/science/logic/surelog/default.nix
@@ -46,8 +46,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     mv $out/lib/surelog/* $out/lib/
-    rm -rf $out/lib/surelog
-    rm -rf $out/lib/pkg
+    mv $out/lib/pkg $out/lib/surelog/
   '';
 
   meta = {
