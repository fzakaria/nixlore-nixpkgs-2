From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] apple_sdk.frameworks.CoreAudioKit: Fix Headers/AUGenericView.h:14:9: fatal error: 'Cocoa/Cocoa.h' file not found
Date: Sun, 01 Nov 2020 01:36:38 +0000
Message-ID: <102306.patch.9879e96887bf@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/9879e96887bfc2075a8555bace9f8d4094890d7e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index b3ed4c12d795..94a54a76d9b2 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -26,7 +26,7 @@ with frameworks; with libs; {
   # framework includes headers that are not available in the pure version.
   CoreFoundation          = {};
   CoreAudio               = { inherit IOKit; };
-  CoreAudioKit            = { inherit AudioUnit; };
+  CoreAudioKit            = { inherit AudioUnit Cocoa; };
   CoreData                = {};
   CoreGraphics            = { inherit Accelerate IOKit IOSurface SystemConfiguration; };
   CoreImage               = {};
