From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] apple_sdk.frameworks.Quartz: Fix Headers/QCView.h:5:9: fatal error: 'AppKit/AppKit.h' file not found
Date: Sun, 01 Nov 2020 01:35:17 +0000
Message-ID: <102306.patch.fb930a9ffb50@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/fb930a9ffb500dcc4dda5a21b7165424b4d5c875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index f4b70e585e70..71f94a93e624 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -121,7 +121,7 @@ with frameworks; with libs; {
   IOBluetooth         = { inherit CoreBluetooth IOKit; };
   JavaVM              = {};
   OpenDirectory       = {};
-  Quartz              = { inherit QuartzCore QuickLook QTKit; };
+  Quartz              = { inherit AppKit QuartzCore QuickLook QTKit; };
   QuartzCore          = { inherit libobjc ApplicationServices CoreVideo OpenCL CoreImage Metal; };
   QuickTime           = { inherit ApplicationServices AudioUnit Carbon CoreAudio CoreServices OpenGL QuartzCore; };
 
