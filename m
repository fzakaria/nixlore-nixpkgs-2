From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu-vm: make use of virtualisation.fileSystems optional
Date: Thu, 10 Aug 2023 21:20:20 +0000
Message-ID: <248418.patch.6c47f887b502@nixpkgs.nixlore.dev>
In-Reply-To: <248418@nixpkgs.nixlore.dev>
References: <248418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248418/commits/6c47f887b502e1ca42e09253f9387bcee77d3b95
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful for testing modules that set fileSystems, without
altering them to set virtualisation.fileSystems instead.
---
 nixos/modules/virtualisation/qemu-vm.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index d0a5ddd87ccf..3e2069337d81 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -293,6 +293,7 @@ in
 
   options = {
 
+    virtualisation.overrideFilesystems = lib.mkEnableOption "overriding fileSystems with virtualisation.fileSystems" // { default = true; };
     virtualisation.fileSystems = options.fileSystems;
 
     virtualisation.memorySize =
@@ -1125,7 +1126,7 @@ in
     # build-vm`) of a system configuration, where the regular value for the
     # `fileSystems' attribute should be disregarded (since those filesystems
     # don't necessarily exist in the VM).
-    fileSystems = mkVMOverride cfg.fileSystems;
+    fileSystems = lib.mkIf cfg.overrideFilesystems (mkVMOverride cfg.fileSystems);
 
     virtualisation.fileSystems = let
       mkSharedDir = tag: share:
