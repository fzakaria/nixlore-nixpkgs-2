From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installation-device: add keyutils to extraDependencies
Date: Thu, 06 Jan 2022 13:58:43 +0000
Message-ID: <153724.patch.62b132f3f797@nixpkgs.nixlore.dev>
In-Reply-To: <153724@nixpkgs.nixlore.dev>
References: <153724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153724/commits/62b132f3f79725a5f1c2b765c31e628a3e77a317
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the installer tries to build keyutils for reasons we haven't dug into yet. add
it to the installer system closure for now to get the test working again.
---
 nixos/modules/profiles/installation-device.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index 3c503fba2a39..8fb0e7634b94 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -99,6 +99,7 @@ with lib;
         stdenvNoCC # for runCommand
         busybox
         jq # for closureInfo
+        keyutils
       ];
 
     # Show all debug messages from the kernel but don't log refused packets
