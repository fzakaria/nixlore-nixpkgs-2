From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] apple_sdk.frameworks.SecurityInterface: Fix Headers/SFAuthorizationView.h:11:9: fatal error: 'Cocoa/Cocoa.h' file not found
Date: Sun, 01 Nov 2020 01:36:21 +0000
Message-ID: <102306.patch.0e33b1ad4027@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/0e33b1ad40276fb7dff6dd3aa5712b96bc58dfc8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 7b0916957300..6719d7f65bac 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -102,7 +102,7 @@ with frameworks; with libs; {
   ScriptingBridge         = {};
   Security                = { inherit IOKit; };
   SecurityFoundation      = {};
-  SecurityInterface       = { inherit Security SecurityFoundation; };
+  SecurityInterface       = { inherit Cocoa Security SecurityFoundation; };
   ServiceManagement       = { inherit Security; };
   Social                  = {};
   SpriteKit               = {};
