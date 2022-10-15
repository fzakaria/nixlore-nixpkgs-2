From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] apple_sdk_11_0: fix circular framework references
Date: Sat, 15 Oct 2022 20:46:30 +0000
Message-ID: <196197.patch.0c3aaf3e6c12@nixpkgs.nixlore.dev>
In-Reply-To: <196197@nixpkgs.nixlore.dev>
References: <196197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196197/commits/0c3aaf3e6c1256bea584d7e8289cd96d3b21866f
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix
index df02336a64fd..1860e150ca1a 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix
@@ -185,10 +185,10 @@ in rec {
       Carbon                  = { inherit IOKit QuartzCore libobjc; };
       CoreAudio               = { inherit IOKit; };
       CoreFoundation          = { inherit libobjc; };
-      CoreGraphics            = { inherit Accelerate IOSurface SystemConfiguration; };
+      CoreGraphics            = { inherit SystemConfiguration; };
       CoreMIDIServer          = { inherit CoreMIDI; };
       CoreMedia               = { inherit ApplicationServices AudioToolbox AudioUnit; };
-      CoreServices            = { inherit CoreAudio CoreData NetFS OpenDirectory ServiceManagement; };
+      CoreServices            = { inherit CoreAudio NetFS ServiceManagement; };
       CoreWLAN                = { inherit SecurityFoundation; };
       DiscRecording           = { inherit IOKit libobjc; };
       Foundation              = { inherit SystemConfiguration libobjc; };
