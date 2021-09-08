From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gnomeExtensions: rename extensionPatches.nix to extensionOverrides.nix
Date: Wed, 08 Sep 2021 20:57:32 +0000
Message-ID: <137131.patch.49041cd82eea@nixpkgs.nixlore.dev>
In-Reply-To: <137131@nixpkgs.nixlore.dev>
References: <137131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137131/commits/49041cd82eeae4d8413c79a10e46d8a1d9e8c083
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/default.nix    |  2 +-
 .../gnome/extensions/extensionOverrides.nix   | 32 +++++++++++++++++++
 .../gnome/extensions/extensionPatches.nix     | 32 -------------------
 3 files changed, 33 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/desktops/gnome/extensions/extensionOverrides.nix
 delete mode 100644 pkgs/desktops/gnome/extensions/extensionPatches.nix

diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
index 2e5e2ade43e2..2937cf6ac798 100644
--- a/pkgs/desktops/gnome/extensions/default.nix
+++ b/pkgs/desktops/gnome/extensions/default.nix
@@ -62,7 +62,7 @@ in rec {
 
   gnomeExtensions = lib.trivial.pipe gnome40Extensions [
     # Apply some custom patches for automatically packaged extensions
-    (callPackage ./extensionPatches.nix {})
+    (callPackage ./extensionOverrides.nix {})
     # Add all manually packaged extensions
     (extensions: extensions // (callPackages ./manuallyPackaged.nix {}))
     # Map the extension UUIDs to readable names
diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
new file mode 100644
index 000000000000..182bdf6ecdfb
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  ddcutil,
+  gjs,
+}:
+# A set of overrides for automatically packaged extensions that require some small fixes.
+# The input must be an attribute set with the extensions' UUIDs as keys and the extension
+# derivations as values. Output is the same, but with patches applied.
+#
+# Note that all source patches refer to the built extension as published on extensions.gnome.org, and not
+# the upstream repository's sources.
+super: super // {
+
+  "display-brightness-ddcutil@themightydeity.github.com" = super."display-brightness-ddcutil@themightydeity.github.com".overrideAttrs (old: {
+    # Has a hard-coded path to a run-time dependency
+    # https://github.com/NixOS/nixpkgs/issues/136111
+    postPatch = ''
+      substituteInPlace "extension.js" --replace "/usr/bin/ddcutil" "${ddcutil}/bin/ddcutil"
+    '';
+  });
+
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
+}
diff --git a/pkgs/desktops/gnome/extensions/extensionPatches.nix b/pkgs/desktops/gnome/extensions/extensionPatches.nix
deleted file mode 100644
index 182bdf6ecdfb..000000000000
--- a/pkgs/desktops/gnome/extensions/extensionPatches.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  ddcutil,
-  gjs,
-}:
-# A set of overrides for automatically packaged extensions that require some small fixes.
-# The input must be an attribute set with the extensions' UUIDs as keys and the extension
-# derivations as values. Output is the same, but with patches applied.
-#
-# Note that all source patches refer to the built extension as published on extensions.gnome.org, and not
-# the upstream repository's sources.
-super: super // {
-
-  "display-brightness-ddcutil@themightydeity.github.com" = super."display-brightness-ddcutil@themightydeity.github.com".overrideAttrs (old: {
-    # Has a hard-coded path to a run-time dependency
-    # https://github.com/NixOS/nixpkgs/issues/136111
-    postPatch = ''
-      substituteInPlace "extension.js" --replace "/usr/bin/ddcutil" "${ddcutil}/bin/ddcutil"
-    '';
-  });
-
-  "gnome-shell-screenshot@ttll.de" = super."gnome-shell-screenshot@ttll.de".overrideAttrs (old: {
-    # Requires gjs
-    # https://github.com/NixOS/nixpkgs/issues/136112
-    postPatch = ''
-      for file in *.js; do
-        substituteInPlace $file --replace "gjs" "${gjs}/bin/gjs"
-      done
-    '';
-  });
-
-}
