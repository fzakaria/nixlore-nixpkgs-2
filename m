From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] xfce.thunar: add testGraphical
Date: Mon, 24 Jan 2022 21:38:17 +0000
Message-ID: <156613.patch.3360c300f62f@nixpkgs.nixlore.dev>
In-Reply-To: <156613@nixpkgs.nixlore.dev>
References: <156613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613/commits/3360c300f62fd36eb2e65e508e682af80540936d
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/thunar/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/desktops/xfce/core/thunar/default.nix b/pkgs/desktops/xfce/core/thunar/default.nix
index 3319141a8be9..2c8649e1c658 100644
--- a/pkgs/desktops/xfce/core/thunar/default.nix
+++ b/pkgs/desktops/xfce/core/thunar/default.nix
@@ -16,6 +16,7 @@
 , makeWrapper
 , symlinkJoin
 , thunarPlugins ? []
+, testGraphical
 }:
 
 let unwrapped = mkXfceDerivation {
@@ -58,6 +59,13 @@ let unwrapped = mkXfceDerivation {
     sed -i -e 's|thunar_dialogs_show_insecure_program (parent, _(".*"), file, exec)|1|' thunar/thunar-file.c
   '';
 
+  passthru.tests = {
+    graphical = testGraphical {
+      package = unwrapped;
+      expectedText = "File";
+    };
+  };
+
   meta = with lib; {
     description = "Xfce file manager";
     maintainers = with maintainers; [ ] ++ teams.xfce.members;
