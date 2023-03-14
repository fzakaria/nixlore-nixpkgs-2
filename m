From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] fixup! de80296bc282d5b294d133f6fa9c7ae9b295f8bd
Date: Tue, 14 Mar 2023 03:48:55 +0000
Message-ID: <221109.patch.187d67244037@nixpkgs.nixlore.dev>
In-Reply-To: <221109@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109/commits/187d67244037bf1eee4761c8b2dda76b77808dfa
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index f798c75e5b87..a3903929ed70 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -287,9 +287,7 @@ in rec {
     with import ./.. { inherit system; };
 
     hydraJob ((evalSystemConfiguration {
-      modules = makeModules system ./maintainers/scripts/ec2/amazon-image.nix {
-          ({ ... }: { amazonImage.sizeMB = "auto"; })
-      };
+      modules = makeModules system ./maintainers/scripts/ec2/amazon-image.nix ({ ... }: { amazonImage.sizeMB = "auto"; });
     }).config.system.build.amazonImage)
 
   );
@@ -319,11 +317,11 @@ in rec {
   # Ensure that all packages used by the minimal NixOS config end up in the channel.
   dummy = forAllSystems (system: pkgs.runCommand "dummy"
     { toplevel = (evalSystemConfiguration {
-        inherit system;
         modules = singleton ({ ... }:
           { fileSystems."/".device  = mkDefault "/dev/sda1";
             boot.loader.grub.device = mkDefault "/dev/sda";
             system.stateVersion = mkDefault "18.03";
+            nixpkgs = { inherit system; };
           });
       }).config.system.build.toplevel;
       preferLocalBuild = true;
