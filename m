From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nix-channel: only try to remove the nix-channel binary if it exists
Date: Tue, 08 Aug 2023 09:47:47 +0000
Message-ID: <247902.patch.5b9258b84dda@nixpkgs.nixlore.dev>
In-Reply-To: <247902@nixpkgs.nixlore.dev>
References: <247902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247902/commits/5b9258b84dda6db8eff1510b85fa16813116c7aa
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may not be there if `system.disableInstallerTools = true`.

(cherry picked from commit b825f65c90107d5ae49cb5fdcd0c52532f60fc42)
---
 nixos/modules/config/nix-channel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index bac3969bcc03..fead36e3f43d 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -86,7 +86,7 @@ in
       '';
 
     environment.extraSetup = mkIf (!cfg.channel.enable) ''
-      rm $out/bin/nix-channel
+      rm --force $out/bin/nix-channel
     '';
 
     # NIX_PATH has a non-empty default according to Nix docs, so we don't unset
