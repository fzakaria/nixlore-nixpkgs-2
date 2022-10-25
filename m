From: "Alan Pearce" <alan@alanpearce.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xserver: add xkbCompat option
Date: Tue, 25 Oct 2022 23:01:09 +0000
Message-ID: <197802.patch.a10f27542a4b@nixpkgs.nixlore.dev>
In-Reply-To: <197802@nixpkgs.nixlore.dev>
References: <197802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197802/commits/a10f27542a4b6bd40376a5b88c2eeaf247fcb5d0
X-GitHub-Login: alinnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 83a71dcf23e0..94ef26810a07 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -327,6 +327,15 @@ in
         '';
       };
 
+      xkbCompat = mkOption {
+        type = types.str;
+        default = "complete";
+        example = "basic";
+        description = lib.mdDoc ''
+          X keyboard compatibility maps for XKB-unaware clients.
+        '';
+      };
+
       xkbModel = mkOption {
         type = types.str;
         default = "pc104";
@@ -645,6 +654,7 @@ in
               Option "XkbLayout" "${cfg.layout}"
               Option "XkbOptions" "${cfg.xkbOptions}"
               Option "XkbVariant" "${cfg.xkbVariant}"
+              Option "XkbCompat" "${cfg.xkbCompat}"
             EndSection
           '';
         }
