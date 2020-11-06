From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/54] apple_sdk.frameworks.MetalKit: Fix Headers/MTKView.h:11:9: fatal error: 'AppKit/AppKit.h' file not found
Date: Fri, 06 Nov 2020 07:45:48 +0000
Message-ID: <103002.patch.f331f72b95eb@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/f331f72b95ebbbddb816ba7d5dc3d38f7a67d6b9
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 193aa40c90fa..1c17a89efd72 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -79,7 +79,7 @@ with frameworks; with libs; {
   MediaPlayer             = [];
   MediaToolbox            = [ AudioToolbox AudioUnit CoreMedia ];
   Metal                   = [];
-  MetalKit                = [ ModelIO Metal ];
+  MetalKit                = [ AppKit ModelIO Metal ];
   ModelIO                 = [ ];
   NetFS                   = [];
   NetworkExtension        = [];
