From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] apple_sdk.frameworks.ScreenSaver: Fix Headers/ScreenSaverView.h:8:9: fatal error: 'AppKit/AppKit.h' file not found
Date: Sun, 01 Nov 2020 01:36:29 +0000
Message-ID: <102306.patch.5a4916d0e736@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/5a4916d0e7363ba2b11dd685176b3b4efa01f0e0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 6719d7f65bac..6146a47044fe 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -97,7 +97,7 @@ with frameworks; with libs; {
   QuickLook               = { inherit ApplicationServices; };
   SafariServices          = { inherit AppKit; };
   SceneKit                = { inherit GLKit; };
-  ScreenSaver             = {};
+  ScreenSaver             = { inherit AppKit; };
   Scripting               = {};
   ScriptingBridge         = {};
   Security                = { inherit IOKit; };
