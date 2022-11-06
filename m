From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mod: add reasonable timeout to nm-wait or users get stuck
Date: Sun, 06 Nov 2022 19:00:54 +0000
Message-ID: <199885.patch.70a07ca702e3@nixpkgs.nixlore.dev>
In-Reply-To: <199885@nixpkgs.nixlore.dev>
References: <199885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199885/commits/70a07ca702e3710de6806eba0303ebc9779c63bc
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e.g. https://github.com/NixOS/nixpkgs/issues/59603#issuecomment-1242785385
---
 nixos/modules/services/networking/networkmanager.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 0aa301251bb6..4d079521812b 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -476,6 +476,7 @@ in {
     };
 
     systemd.services.NetworkManager-wait-online = {
+      serviceConfig.TimeoutSec = 10;
       wantedBy = [ "network-online.target" ];
     };
 
