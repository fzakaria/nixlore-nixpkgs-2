From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] nixos/networkd: enable by default
Date: Wed, 23 Nov 2022 09:37:07 +0000
Message-ID: <202488.patch.6d40ec504d68@nixpkgs.nixlore.dev>
In-Reply-To: <202488@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488/commits/6d40ec504d68234d6ce0225766928bce85a32f4e
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index b7a4282f9727..42998f3effc0 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1291,12 +1291,14 @@ in
     };
 
     networking.useNetworkd = mkOption {
-      default = false;
+      default = true;
       type = types.bool;
       description = lib.mdDoc ''
-        Whether we should use networkd as the network configuration backend or
-        the legacy script based system. Note that this option is experimental,
-        enable at your own risk.
+        Whether to use systemd-networkd to manage network interface
+        configuration. networkd provides more declarative, versatile
+        and reliable network configuration than the legacy scripted
+        networking setup, but may require config changes when
+        upgrading.
       '';
     };
 
