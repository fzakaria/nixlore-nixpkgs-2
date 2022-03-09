From: "Giulio De Pasquale" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Jellyfin: Disable ProtectClock to allow NVENC, NVDEC acceleration
Date: Wed, 09 Mar 2022 19:45:04 +0000
Message-ID: <163491.patch.81781c338d94@nixpkgs.nixlore.dev>
In-Reply-To: <163491@nixpkgs.nixlore.dev>
References: <163491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163491/commits/81781c338d94c2a50eb279adcc8f5bcaf4f8f34b
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/jellyfin.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index cc8d6f027b6c..64b74ddd7082 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -73,7 +73,8 @@ in
         PrivateDevices = true;
         PrivateUsers = true;
 
-        ProtectClock = true;
+        # Disabled as it does not allow Jellyfin to interface with CUDA devices
+        # ProtectClock = true;
         ProtectControlGroups = true;
         ProtectHostname = true;
         ProtectKernelLogs = true;
