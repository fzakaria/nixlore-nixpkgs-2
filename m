From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gnomeExtensions.brightness-control-using-ddcutil: Fix paths
Date: Wed, 08 Sep 2021 20:57:29 +0000
Message-ID: <137131.patch.0ce4ae676a81@nixpkgs.nixlore.dev>
In-Reply-To: <137131@nixpkgs.nixlore.dev>
References: <137131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137131/commits/0ce4ae676a817d028af86931ccd4a23f4e9fb4eb
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #136111.
---
 pkgs/desktops/gnome/extensions/extensionPatches.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/desktops/gnome/extensions/extensionPatches.nix b/pkgs/desktops/gnome/extensions/extensionPatches.nix
index 21c75ebf1966..2188e06d4338 100644
--- a/pkgs/desktops/gnome/extensions/extensionPatches.nix
+++ b/pkgs/desktops/gnome/extensions/extensionPatches.nix
@@ -11,4 +11,12 @@
 # the upstream repository's sources.
 super: super // {
 
+  "display-brightness-ddcutil@themightydeity.github.com" = super."display-brightness-ddcutil@themightydeity.github.com".overrideAttrs (old: {
+    # Has a hard-coded path to a run-time dependency
+    # https://github.com/NixOS/nixpkgs/issues/136111
+    postPatch = ''
+      substituteInPlace "extension.js" --replace "/usr/bin/ddcutil" "${ddcutil}/bin/ddcutil"
+    '';
+  });
+
 }
