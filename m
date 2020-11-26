From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apple_sdk.frameworks.AVFoundation: Add missing CoreMedia
Date: Thu, 26 Nov 2020 19:24:05 +0000
Message-ID: <105065.patch.eb1d742813a5@nixpkgs.nixlore.dev>
In-Reply-To: <105065@nixpkgs.nixlore.dev>
References: <105065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105065/commits/eb1d742813a59dcee35cfc2c0702d482e56809a3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes apple-framework-AVFoundation/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h:17:9: fatal error: 'CoreMedia/CMTime.h' file not found
---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index bf0b134773d5..5f454fa4efe2 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -6,7 +6,7 @@
 
 with frameworks; with libs; {
   AGL                     = { inherit Carbon OpenGL; };
-  AVFoundation            = { inherit ApplicationServices CoreGraphics; };
+  AVFoundation            = { inherit ApplicationServices CoreGraphics CoreMedia; };
   AVKit                   = {};
   Accounts                = {};
   AddressBook             = { inherit libobjc Carbon ContactsPersistence; };
