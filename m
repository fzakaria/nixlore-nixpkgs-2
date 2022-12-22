From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Throw users of mutable-only containers under the bus
Date: Thu, 22 Dec 2022 18:56:22 +0000
Message-ID: <207313.patch.2149d0a3b37c@nixpkgs.nixlore.dev>
In-Reply-To: <207313@nixpkgs.nixlore.dev>
References: <207313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207313/commits/2149d0a3b37cb3c0b263faa80c3ecaa7b0cf6626
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change has the effect of allowing an empty configuration to be
valid without stateVersion.
---
 nixos/modules/virtualisation/nixos-containers.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index e1e640c44742..c961a6816117 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -463,7 +463,8 @@ in
 
     boot.enableContainers = mkOption {
       type = types.bool;
-      default = true;
+      default = config.containers != { };
+      defaultText = lib.literalExpression "config.containers != { }";
       description = lib.mdDoc ''
         Whether to enable support for NixOS containers. Defaults to true
         (at no cost if containers are not actually used).
