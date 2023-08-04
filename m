From: "Vincent Haupert" <vincent@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/amd.sev: add "systemd" udev TAG to `/dev/sev`
Date: Fri, 04 Aug 2023 12:31:15 +0000
Message-ID: <247107.patch.5d27147f0e46@nixpkgs.nixlore.dev>
In-Reply-To: <247107@nixpkgs.nixlore.dev>
References: <247107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247107/commits/5d27147f0e464f32f11f668fccd775b8ef37fbf7
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows adding dependencies on `/dev/sev` in systemd units, e.g.,
`After=dev-sev.device`. See systemd.device(5) for details.
---
 nixos/modules/hardware/cpu/amd-sev.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/cpu/amd-sev.nix b/nixos/modules/hardware/cpu/amd-sev.nix
index 28ee07f005ba..c94056e8c9b9 100644
--- a/nixos/modules/hardware/cpu/amd-sev.nix
+++ b/nixos/modules/hardware/cpu/amd-sev.nix
@@ -45,7 +45,7 @@ in
       };
 
       services.udev.extraRules = with cfg; ''
-        KERNEL=="sev", OWNER="${user}", GROUP="${group}", MODE="${mode}"
+        KERNEL=="sev", OWNER="${user}", GROUP="${group}", MODE="${mode}", TAG+="systemd"
       '';
     };
   }
