From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/system: disallow system.copySystemConfiguration in pure eval mode
Date: Wed, 29 Mar 2023 14:50:27 +0000
Message-ID: <223760.patch.48b2f723f58b@nixpkgs.nixlore.dev>
In-Reply-To: <223760@nixpkgs.nixlore.dev>
References: <223760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223760/commits/48b2f723f58b7b80f4398317108fb17a428b3a9c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already broken, so let's give it a better error message.
---
 nixos/modules/system/activation/top-level.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 896f8c0a6935..74ab7070fd0f 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -338,6 +338,12 @@ in
 
 
   config = {
+    assertions = [
+      {
+        assertion = config.system.copySystemConfiguration -> !lib.inPureEvalMode;
+        message = "system.copySystemConfiguration is not supported with flakes";
+      }
+    ];
 
     system.extraSystemBuilderCmds =
       optionalString
