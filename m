From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add gnome41Extensions
Date: Tue, 19 Oct 2021 20:31:17 +0000
Message-ID: <142215.c947082214@nixpkgs.nixlore.dev>
In-Reply-To: <142215@nixpkgs.nixlore.dev>
References: <142215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142215#issuecomment-947082214
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I would try to also keep the GNOME 40 extensions because they are likely compatible (the user can set an option to disable GNOME's version check). So maybe try going with `gnomeExtensions = lib.trivial.pipe (gnome40Extensions // gnome41Extensions) [`.

On another note, I had a look at `extensionOverrides.nix` and suggest the following changes:

```diff
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
index c7bc0b65ab4..7e6c7682e72 100644
--- a/pkgs/desktops/gnome/extensions/extensionRenames.nix
+++ b/pkgs/desktops/gnome/extensions/extensionRenames.nix
@@ -3,10 +3,21 @@
 # - Every item from ./collisions.json (for the respective Shell version) should have an entry in here
 # - Set the value to `null` for filtering (duplicate or unmaintained extensions)
 # - Sort the entries in order of appearance in the collisions.json
+# - Make a separate section for each GNOME version. Collisions will come back eventually
+#   as the extensions are updated.
 {
   "apps-menu@gnome-shell-extensions.gcampax.github.com" = "applications-menu";
   "Applications_Menu@rmy.pobox.com" = "frippery-applications-menu";
 
+  "floatingDock@sun.wxg@gmail.com" = "floating-dock-2";
+  "floating-dock@nandoferreira_prof@hotmail.com" = "floating-dock";
+
+  # ############################################################################
+  # These are conflicts for older extensions (i.e. they don't support the latest GNOME version).
+  # Make sure to move them up once they are updated
+
+  # ####### GNOME 40 #######
+
   "workspace-indicator@gnome-shell-extensions.gcampax.github.com" = "workspace-indicator";
   "horizontal-workspace-indicator@tty2.io" = "workspace-indicator-2";
 
@@ -38,22 +49,14 @@
   "extension-list@tu.berry" = "extension-list";
   "screen-lock@garciabaameiro.com" = "screen-lock"; # Don't know why they got 'extension-list' as slug
 
-  "floatingDock@sun.wxg@gmail.com" = "floating-dock-2";
-  "floating-dock@nandoferreira_prof@hotmail.com" = "floating-dock";
-
-  # ############################################################################
-  # These are conflicts for 3.38 extensions. They will very probably come back
-  # once more of them support 40.
+  # ####### GNOME 3.38 #######
 
   # See https://github.com/pbxqdown/gnome-shell-extension-transparent-window/issues/12#issuecomment-800765381
-  #"transparent-window@pbxqdown.github.com" = "transparent-window";
-  #"transparentwindows.mdirshad07" = null;
-
-  #"floatingDock@sun.wxg@gmail.com" = "floating-dock";
-  #"floating-dock@nandoferreira_prof@hotmail.com" = "floating-dock-2";
+  "transparent-window@pbxqdown.github.com" = "transparent-window";
+  "transparentwindows.mdirshad07" = null;
 
   # That extension is broken because of https://github.com/NixOS/nixpkgs/issues/118612
-  #"flypie@schneegans.github.com" = null;
+  "flypie@schneegans.github.com" = null;
 
 
   # ############################################################################
```

Basically, what I did was:

- Comment back in the 3.38 collisions (they are no-op, but we need the 40 collisions and it would have been inconsistent otherwise)
- Remove a duplicate entry that was commented out (sorry about that, I must have done sloppy code review on one of the updates).
- Move the GNOME 41 collisions to the top
- Move the sections around a bit, and adjust the comments & documentation
