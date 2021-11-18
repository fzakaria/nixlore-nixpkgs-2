From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Support XDG-conformant locations for the nix channels list
Date: Thu, 18 Nov 2021 17:51:07 +0000
Message-ID: <146515.patch.4229a068ff14@nixpkgs.nixlore.dev>
In-Reply-To: <146515@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515/commits/4229a068ff1409a7e5d8fa15f5091b3f6c8819d6
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: https://github.com/NixOS/nix/pull/5588
---
 nixos/modules/services/misc/nix-daemon.nix          | 2 +-
 nixos/modules/virtualisation/amazon-init.nix        | 1 +
 nixos/modules/virtualisation/digital-ocean-init.nix | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 4ea45888e5fc..7d6fd92163ba 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -636,7 +636,7 @@ in
         install -m 0755 -d /nix/var/nix/{gcroots,profiles}/per-user
 
         # Subscribe the root user to the NixOS channel by default.
-        if [ ! -e "/root/.nix-channels" ]; then
+        if [ ! -e "/root/.nix-channels" ] && [ ! -e /root/.local/share/nix/channels ]; then
             echo "${config.system.defaultChannel} nixos" > "/root/.nix-channels"
         fi
       '';
diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
index 4f2f8df90eb8..a13a9903dcb4 100644
--- a/nixos/modules/virtualisation/amazon-init.nix
+++ b/nixos/modules/virtualisation/amazon-init.nix
@@ -37,6 +37,7 @@ let
         done < <(printf "%s\n" "$channels")
 
         if [[ -n "$channels" ]]; then
+          # We don't use the new XDG location here to stay compatible with old Nix
           printf "%s" "$channels" > /root/.nix-channels
           nix-channel --update
         fi
diff --git a/nixos/modules/virtualisation/digital-ocean-init.nix b/nixos/modules/virtualisation/digital-ocean-init.nix
index 4339d91de168..5b1067df3ed2 100644
--- a/nixos/modules/virtualisation/digital-ocean-init.nix
+++ b/nixos/modules/virtualisation/digital-ocean-init.nix
@@ -70,6 +70,7 @@ in {
             done
 
             if [[ -n "$channels" ]]; then
+              # We don't use the new XDG location here to stay compatible with old Nix
               printf "%s" "$channels" > /root/.nix-channels
               nix-channel --update
             fi
