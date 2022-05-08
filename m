From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/usbrelayd: set myself as module maintainer
Date: Sun, 08 May 2022 19:27:33 +0000
Message-ID: <172080.patch.26ec7081d647@nixpkgs.nixlore.dev>
In-Reply-To: <172080@nixpkgs.nixlore.dev>
References: <172080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172080/commits/26ec7081d647a51d63ac0695ad43758178f6962a
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot setting that when creating the module.
---
 nixos/modules/services/hardware/usbrelayd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/hardware/usbrelayd.nix b/nixos/modules/services/hardware/usbrelayd.nix
index a0d3f15f684a..2cee4e1ff7e8 100644
--- a/nixos/modules/services/hardware/usbrelayd.nix
+++ b/nixos/modules/services/hardware/usbrelayd.nix
@@ -40,4 +40,8 @@ in
     };
     users.groups.usbrelay = { };
   };
+
+  meta = {
+    maintainers = with lib.maintainers; [ wentasah ];
+  };
 }
