From: "Leo Gaskin" <leo.gaskin@le0.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sddm: Grant SDDM access to icons in home directories
Date: Sun, 09 Jan 2022 15:33:36 +0000
Message-ID: <154152.patch.5eaf1b853a62@nixpkgs.nixlore.dev>
In-Reply-To: <154152@nixpkgs.nixlore.dev>
References: <154152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154152/commits/5eaf1b853a62af47e11b6d5489a3c811bc512aa4
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/sddm.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
index 529a086381f0..ea19890bf875 100644
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ b/nixos/modules/services/x11/display-managers/sddm.nix
@@ -283,6 +283,14 @@ in
       # Instead we use tmpfiles.d to ensure it gets wiped.
       # This causes a small but perceptible delay when SDDM starts.
       "e ${config.users.users.sddm.home}/.cache - - - 0"
-    ];
+    ] ++ lib.flatten (lib.mapAttrsToList
+      (_: user: [
+        # SDDM requires access to home directories to access user icons:
+        # https://github.com/sddm/sddm/blob/master/README.md#no-user-icon
+        "a+ ${user.home}            - - - - m:x,u:sddm:x"
+        "a+ ${user.home}/.face.icon - - - - m:r,u:sddm:r"
+      ])
+      (lib.filterAttrs (_: user: user.isNormalUser) config.users.users)
+    );
   };
 }
