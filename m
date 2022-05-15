From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] epgstation: move node-pre-gyp and node-gyp-build to buildInputs
Date: Sun, 15 May 2022 01:31:50 +0000
Message-ID: <173079.patch.834477e4d43f@nixpkgs.nixlore.dev>
In-Reply-To: <173079@nixpkgs.nixlore.dev>
References: <173079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173079/commits/834477e4d43f45bf34f52804015783298e4e2ff1
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/epgstation/default.nix | 2 +-
 pkgs/development/node-packages/default.nix     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/epgstation/default.nix b/pkgs/applications/video/epgstation/default.nix
index c93c0f94fa9b..323b22c7883d 100644
--- a/pkgs/applications/video/epgstation/default.nix
+++ b/pkgs/applications/video/epgstation/default.nix
@@ -42,7 +42,7 @@ let
     production = false;
 
     buildInputs = [ bash ];
-    nativeBuildInputs = drv.nativeBuildInputs ++ [
+    nativeBuildInputs = (drv.nativeBuildInputs or [ ]) ++ [
       makeWrapper
     ];
 
diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index e65802f68339..afeb5e35f2c8 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -119,7 +119,7 @@ let
     # NOTE: this is a stub package to fetch npm dependencies for
     # ../../applications/video/epgstation
     epgstation = super."epgstation-../../applications/video/epgstation".override (drv: {
-      nativeBuildInputs = [ self.node-pre-gyp self.node-gyp-build ];
+      buildInputs = [ self.node-pre-gyp self.node-gyp-build ];
       meta = drv.meta // {
         platforms = pkgs.lib.platforms.none;
       };
