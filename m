From: "goodspark" <spark.did.a.code@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftformat: Fix build
Date: Tue, 15 Aug 2023 19:28:02 +0000
Message-ID: <249379.patch.9e82213cca56@nixpkgs.nixlore.dev>
In-Reply-To: <249379@nixpkgs.nixlore.dev>
References: <249379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249379/commits/9e82213cca56987e4b5b35eee54709b6de2223b7
X-GitHub-Login: goodspark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Macs with XCode 14, swiftformat builds no longer work because the value for 'no code sign identity' was changed from an empty string to a dash.
---
 pkgs/development/tools/swiftformat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/swiftformat/default.nix b/pkgs/development/tools/swiftformat/default.nix
index 823496693f25..5962f5623b0e 100644
--- a/pkgs/development/tools/swiftformat/default.nix
+++ b/pkgs/development/tools/swiftformat/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   buildPhase = ''
     /usr/bin/xcodebuild -project SwiftFormat.xcodeproj \
       -scheme "SwiftFormat (Command Line Tool)" \
-      CODE_SIGN_IDENTITY= SYMROOT=build OBJROOT=build
+      CODE_SIGN_IDENTITY=- SYMROOT=build OBJROOT=build
   '';
 
   installPhase = ''
