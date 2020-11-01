From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] apple_sdk.frameworks.AVKit: Fix Headers/AVCaptureView.h:10:9: fatal error: 'AppKit/AppKit.h' file not found
Date: Sun, 01 Nov 2020 01:35:51 +0000
Message-ID: <102306.patch.37c842599948@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/37c842599948fc8c5e89c864ed92cc4a3c4b2d1d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 70d26fb60440..c8c70d2d2f4e 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -7,7 +7,7 @@
 with frameworks; with libs; {
   AGL                     = { inherit Carbon OpenGL; };
   AVFoundation            = { inherit ApplicationServices CoreGraphics CoreMedia MediaToolbox; };
-  AVKit                   = {};
+  AVKit                   = { inherit AppKit; };
   Accounts                = {};
   AddressBook             = { inherit libobjc Carbon ContactsPersistence; };
   AppKit                  = { inherit ApplicationServices AudioToolbox AudioUnit Foundation QuartzCore UIFoundation; };
