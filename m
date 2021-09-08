From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gnomeExtensions.screenshot-tool: Fix paths
Date: Wed, 08 Sep 2021 20:57:30 +0000
Message-ID: <137131.patch.48064d95d944@nixpkgs.nixlore.dev>
In-Reply-To: <137131@nixpkgs.nixlore.dev>
References: <137131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137131/commits/48064d95d944709a7eb679c0129c424c63c52371
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #136112.
---
 pkgs/desktops/gnome/extensions/extensionPatches.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/gnome/extensions/extensionPatches.nix b/pkgs/desktops/gnome/extensions/extensionPatches.nix
index 2188e06d4338..182bdf6ecdfb 100644
--- a/pkgs/desktops/gnome/extensions/extensionPatches.nix
+++ b/pkgs/desktops/gnome/extensions/extensionPatches.nix
@@ -19,4 +19,14 @@ super: super // {
     '';
   });
 
+  "gnome-shell-screenshot@ttll.de" = super."gnome-shell-screenshot@ttll.de".overrideAttrs (old: {
+    # Requires gjs
+    # https://github.com/NixOS/nixpkgs/issues/136112
+    postPatch = ''
+      for file in *.js; do
+        substituteInPlace $file --replace "gjs" "${gjs}/bin/gjs"
+      done
+    '';
+  });
+
 }
