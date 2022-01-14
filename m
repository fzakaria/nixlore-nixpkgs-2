From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/build-vm.nix: Fix docs eval
Date: Fri, 14 Jan 2022 18:18:47 +0000
Message-ID: <155022.patch.8a552994d8e9@nixpkgs.nixlore.dev>
In-Reply-To: <155022@nixpkgs.nixlore.dev>
References: <155022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155022/commits/8a552994d8e91b206b7d807917d1bbca54ce1145
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick fix. Might be possible to provide `extendModules`?
---
 nixos/modules/virtualisation/build-vm.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/virtualisation/build-vm.nix b/nixos/modules/virtualisation/build-vm.nix
index 3baa84cce018..4a4694950f98 100644
--- a/nixos/modules/virtualisation/build-vm.nix
+++ b/nixos/modules/virtualisation/build-vm.nix
@@ -52,4 +52,7 @@ in
     };
 
   };
+
+  # uses extendModules
+  meta.buildDocsInSandbox = false;
 }
