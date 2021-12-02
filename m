From: "Dmitriy" <43755002+psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix gnomeExtetnsions.ddterm gjs requirement
Date: Thu, 02 Dec 2021 14:13:01 +0000
Message-ID: <148283.patch.94f9f18a415a@nixpkgs.nixlore.dev>
In-Reply-To: <148283@nixpkgs.nixlore.dev>
References: <148283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148283/commits/94f9f18a415abcbe291f94a401622fdcb4f2f4ff
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/extensionOverrides.nix   | 23 ++++++++++---------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index b431e7da4427..e13885414d3e 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -20,7 +20,7 @@ in
 #
 # Note that all source patches refer to the built extension as published on extensions.gnome.org, and not
 # the upstream repository's sources.
-super: lib.trivial.pipe super [
+super: lib.trivial.pipe super (lib.lists.flatten [
   (patchExtension "caffeine@patapon.info" (old: {
     meta.maintainers = with lib.maintainers; [ eperuffo ];
   }))
@@ -52,15 +52,16 @@ super: lib.trivial.pipe super [
     '';
   }))
 
-  (patchExtension "gnome-shell-screenshot@ttll.de" (old: {
-    # Requires gjs
-    # https://github.com/NixOS/nixpkgs/issues/136112
-    postPatch = ''
-      for file in *.js; do
-        substituteInPlace $file --replace "gjs" "${gjs}/bin/gjs"
-      done
-    '';
-  }))
+  (lib.lists.forEach [ "gnome-shell-screenshot@ttll.de" "ddterm@amezin.github.com" ] ( extension:
+    patchExtension extension (old: {
+      # Requires gjs
+      # https://github.com/NixOS/nixpkgs/issues/136112
+      postPatch = ''
+        for file in *.js; do
+          substituteInPlace $file --replace "gjs" "${gjs}/bin/gjs"
+        done
+      '';
+  })))
 
   (patchExtension "unite@hardpixel.eu" (old: {
     buildInputs = [ xprop ];
@@ -76,4 +77,4 @@ super: lib.trivial.pipe super [
         --replace "GLib.build_filenamev([GLib.DIR_SEPARATOR_S, 'usr', 'share', 'touchegg', 'touchegg.conf'])" "'${touchegg}/share/touchegg/touchegg.conf'"
     '';
   }))
-]
+])
