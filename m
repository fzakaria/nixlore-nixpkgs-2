From: "Lorenz Brun" <lorenz@brun.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak: patch for references to store again
Date: Thu, 16 Mar 2023 01:05:37 +0000
Message-ID: <221408.patch.d47482fbb77f@nixpkgs.nixlore.dev>
In-Reply-To: <221408@nixpkgs.nixlore.dev>
References: <221408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221408/commits/d47482fbb77fd3bf21174dc53c148ae2614d107e
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #141913 we switched from patching flatpak to not store store paths in
launchers to wrapping it with FLATPAK_BINARY. But this has the
disadvantage of needing to wrap every consumer of Flatpak (see #200873).

On @jtojnar's suggestion this goes back to patching over using
FLATPAK_BINARY.
---
 .../development/libraries/flatpak/default.nix | 11 +++---
 .../flatpak/use-flatpak-from-path.patch       | 34 +++++++++++++++++++
 2 files changed, 38 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/libraries/flatpak/use-flatpak-from-path.patch

diff --git a/pkgs/development/libraries/flatpak/default.nix b/pkgs/development/libraries/flatpak/default.nix
index 14e6abd90065..65d76cc13e51 100644
--- a/pkgs/development/libraries/flatpak/default.nix
+++ b/pkgs/development/libraries/flatpak/default.nix
@@ -89,6 +89,10 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/NixOS/nixpkgs/issues/53441
     ./unset-env-vars.patch
 
+    # Always use flatpak from PATH to avoid references to the Nix store in launchers.
+    # Using FLATPAK_BINARY instead has the disadvantage of needing to wrap every user.
+    ./use-flatpak-from-path.patch
+
     # The icon validator needs to access the gdk-pixbuf loaders in the Nix store
     # and cannot bind FHS paths since those are not available on NixOS.
     finalAttrs.passthru.icon-validator-patch
@@ -176,13 +180,6 @@ stdenv.mkDerivation (finalAttrs: {
     PATH=${lib.makeBinPath [vsc-py]}:$PATH patchShebangs --build subprojects/variant-schema-compiler/variant-schema-compiler
   '';
 
-  preFixup = ''
-    gappsWrapperArgs+=(
-      # Use flatpak from PATH in exported assets (e.g. desktop files).
-      --set FLATPAK_BINARY flatpak
-    )
-  '';
-
   passthru = {
     icon-validator-patch = substituteAll {
       src = ./fix-icon-validation.patch;
diff --git a/pkgs/development/libraries/flatpak/use-flatpak-from-path.patch b/pkgs/development/libraries/flatpak/use-flatpak-from-path.patch
new file mode 100644
index 000000000000..9ce7b1f9b93e
--- /dev/null
+++ b/pkgs/development/libraries/flatpak/use-flatpak-from-path.patch
@@ -0,0 +1,34 @@
+From 5515c31ce221159841c279c90c994ef071fe773b Mon Sep 17 00:00:00 2001
+From: Lorenz Brun <lorenz@brun.one>
+Date: Thu, 16 Mar 2023 01:19:17 +0100
+Subject: [PATCH] Use flatpak from PATH
+
+---
+ common/flatpak-dir.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/common/flatpak-dir.c b/common/flatpak-dir.c
+index 84816389..06c17f94 100644
+--- a/common/flatpak-dir.c
++++ b/common/flatpak-dir.c
+@@ -7593,7 +7593,7 @@ export_desktop_file (const char         *app,
+ 
+       new_exec = g_string_new ("");
+       if ((flatpak = g_getenv ("FLATPAK_BINARY")) == NULL)
+-        flatpak = FLATPAK_BINDIR "/flatpak";
++        flatpak = "flatpak";
+ 
+       g_string_append_printf (new_exec,
+                               "%s run --branch=%s --arch=%s",
+@@ -8939,7 +8939,7 @@ flatpak_dir_deploy (FlatpakDir          *self,
+                                        error))
+         return FALSE;
+       if ((flatpak = g_getenv ("FLATPAK_BINARY")) == NULL)
+-        flatpak = FLATPAK_BINDIR "/flatpak";
++        flatpak = "flatpak";
+ 
+       bin_data = g_strdup_printf ("#!/bin/sh\nexec %s run --branch=%s --arch=%s %s \"$@\"\n",
+                                   flatpak, escaped_branch, escaped_arch, escaped_app);
+-- 
+2.39.2
+
