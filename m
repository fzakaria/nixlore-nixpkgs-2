From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zram: discard pages when freed
Date: Sun, 13 Feb 2022 16:52:12 +0000
Message-ID: <159863.patch.4a4b82bec032@nixpkgs.nixlore.dev>
In-Reply-To: <159863@nixpkgs.nixlore.dev>
References: <159863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159863/commits/4a4b82bec0329ee9c5e4310172a13cc50b8e8e6b
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/zram.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
index 1f513b7e4dae..24358eaa49a1 100644
--- a/nixos/modules/config/zram.nix
+++ b/nixos/modules/config/zram.nix
@@ -195,6 +195,7 @@ in
           {
             device = "/dev/${dev}";
             priority = cfg.priority;
+            discardPolicy = "both"; # Wouldn't free backing pages after unswap otherwise
           };
       in map useZramSwap devices;
 
