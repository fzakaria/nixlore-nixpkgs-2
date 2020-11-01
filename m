From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] apple_sdk.frameworks.MapKit: Fix Headers/MKAnnotation.h:9:9: fatal error: 'CoreLocation/CoreLocation.h' file not found
Date: Sun, 01 Nov 2020 01:35:38 +0000
Message-ID: <102306.patch.7ac9e6a1f466@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/7ac9e6a1f4667efb9f3f324ec07c630f56f9885f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 37ef15dca31d..cd917e4429c2 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -75,7 +75,7 @@ with frameworks; with libs; {
   LDAP                    = {};
   LatentSemanticMapping   = { inherit Carbon; };
   LocalAuthentication     = {};
-  MapKit                  = {};
+  MapKit                  = { inherit CoreLocation; };
   MediaAccessibility      = { inherit CoreGraphics CoreText QuartzCore; };
   MediaPlayer             = {};
   MediaToolbox            = { inherit AudioToolbox AudioUnit CoreMedia; };
