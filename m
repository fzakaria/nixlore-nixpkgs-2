From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] bootspec: pass children
Date: Wed, 23 Nov 2022 10:58:28 +0000
Message-ID: <202498.patch.f0a9622e2fda@nixpkgs.nixlore.dev>
In-Reply-To: <202498@nixpkgs.nixlore.dev>
References: <202498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202498/commits/f0a9622e2fda304343a9b4177a2abde65199e8a1
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 9733bc55ae1b..1d8f41fe9e11 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -3,6 +3,10 @@
 with lib;
 
 let
+  children =
+    mapAttrs
+      (childName: childConfig: childConfig.configuration.system.build.toplevel)
+      config.specialisation;
   systemBuilder =
     let
       kernelPath = "${config.boot.kernelPackages.kernel}/" +
