From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/sanoid: add utilities useful to syncoid
Date: Thu, 08 Jun 2023 19:43:45 +0000
Message-ID: <236729.patch.920191e0f40b@nixpkgs.nixlore.dev>
In-Reply-To: <236729@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729/commits/920191e0f40b562fe572f13cb30c3cef7f50477e
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/sanoid.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
index ff033e0e2a94..95c97b64f1cb 100644
--- a/nixos/modules/services/backup/sanoid.nix
+++ b/nixos/modules/services/backup/sanoid.nix
@@ -292,6 +292,13 @@ in
     };
 
     environment.etc."sanoid/sanoid.conf".text = configFile;
+
+    # Put those packages in the global environment
+    # so that syncoid can find them when targeting this host through ssh.
+    environment.systemPackages = with pkgs; [
+      lzop
+      mbuffer
+    ];
   };
 
   meta.maintainers = with lib.maintainers; [ lopsided98 ];
