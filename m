From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/desktop-managers/{none,plasma5}: allow to use external window managers
Date: Sun, 01 Nov 2020 06:31:21 +0000
Message-ID: <102322.patch.7c5f54b44e7a@nixpkgs.nixlore.dev>
In-Reply-To: <102322@nixpkgs.nixlore.dev>
References: <102322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102322/commits/7c5f54b44e7a5a332da88995e38bf358f82ee5ac
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/none.nix   |  5 ++++-
 .../modules/services/x11/desktop-managers/plasma5.nix  | 10 +++++++++-
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/none.nix b/nixos/modules/services/x11/desktop-managers/none.nix
index af7a376ae029..c97a74ddb8fb 100644
--- a/nixos/modules/services/x11/desktop-managers/none.nix
+++ b/nixos/modules/services/x11/desktop-managers/none.nix
@@ -1,7 +1,10 @@
 {
   services.xserver.desktopManager.session =
     [ { name = "none";
-        start = "";
+        supportExternalWM = true;
+        genStart = wm: ''
+          ${wm}
+        '';
       }
     ];
 }
diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index d6cf86d3a2e6..1d282a965ef1 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -194,7 +194,15 @@ in
       services.xserver.desktopManager.session = singleton {
         name = "plasma5";
         bgSupport = true;
-        start = startplasma;
+        genStart = wm:
+         if pkg == null
+         then startplasma
+         else ''
+           export KDEWM=${wm}
+
+           ${startplasma}
+         '';
+        supportExternalWM = true;
       };
 
       security.wrappers = {
