From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] apple_sdk.frameworks.MetalKit: Fix Headers/MTKView.h:11:9: fatal error: 'AppKit/AppKit.h' file not found
Date: Sun, 01 Nov 2020 01:36:03 +0000
Message-ID: <102306.patch.0494bb6e4f53@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/0494bb6e4f537cd8c0c03490d0bd68bf4141a504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index edace99309bd..7d9a6c113188 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -80,7 +80,7 @@ with frameworks; with libs; {
   MediaPlayer             = {};
   MediaToolbox            = { inherit AudioToolbox AudioUnit CoreMedia; };
   Metal                   = {};
-  MetalKit                = { inherit ModelIO Metal; };
+  MetalKit                = { inherit AppKit ModelIO Metal; };
   ModelIO                 = {};
   NetFS                   = {};
   NetworkExtension        = {};
