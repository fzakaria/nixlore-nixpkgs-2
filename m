From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/54] apple_sdk.frameworks.CoreAudioKit: Fix Headers/AUGenericView.h:14:9: fatal error: 'Cocoa/Cocoa.h' file not found
Date: Fri, 06 Nov 2020 07:45:57 +0000
Message-ID: <103002.patch.aaf11e3f5c42@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/aaf11e3f5c4282566d28a1d403a3c58485685b6f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 4e7b78a811fd..ada474dcef58 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -26,7 +26,7 @@ with frameworks; with libs; {
   # framework includes headers that are not available in the pure version.
   CoreFoundation          = [];
   CoreAudio               = [ IOKit ];
-  CoreAudioKit            = [ AudioUnit ];
+  CoreAudioKit            = [ AudioUnit Cocoa ];
   CoreData                = [];
   CoreGraphics            = [ Accelerate IOKit IOSurface SystemConfiguration ];
   CoreImage               = [];
