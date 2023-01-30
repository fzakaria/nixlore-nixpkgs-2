From: "Tomo" <68489118+Tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] craftos-pc: init plugins compatibility
Date: Mon, 30 Jan 2023 01:24:55 +0000
Message-ID: <213486.patch.124084b8e924@nixpkgs.nixlore.dev>
In-Reply-To: <213486@nixpkgs.nixlore.dev>
References: <213486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213486/commits/124084b8e9240e2d39251b9068b259fc00e596bb
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/craftos-pc/wrapper.nix          | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 10 ++-
 2 files changed, 67 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/emulators/craftos-pc/wrapper.nix

diff --git a/pkgs/applications/emulators/craftos-pc/wrapper.nix b/pkgs/applications/emulators/craftos-pc/wrapper.nix
new file mode 100644
index 000000000000..9722ac31cc0e
--- /dev/null
+++ b/pkgs/applications/emulators/craftos-pc/wrapper.nix
@@ -0,0 +1,63 @@
+# Shamelessly stolen and modified from mpv/wrapper.nix
+# Arguments that this derivation gets when it is created with `callPackage`
+{ stdenv
+, lib
+, makeWrapper
+, symlinkJoin
+}:
+
+# the unwrapped CraftOS-PC derivation - 1st argument to `wrapCraftos`
+craftos-pc:
+
+let
+  # arguments to the function (exposed as `wrapMpv` in all-packages.nix)
+  wrapper = {
+    extraMakeWrapperArgs ? [],
+    # a set of derivations (probably from `craftosPlugins`) where each is
+    # expected to have a `pluginName` passthru attribute that points to the
+    # name of the script that would reside in the script's derivation's
+    # `$out/share/craftos/plugins/`.
+    plugins ? [],
+  }:
+  let
+    # All arguments besides the input and output binaries (${craftos-pc}/bin/craftos and
+    # $out/bin/craftos). These are used by the darwin specific makeWrapper call
+    # used to wrap $out/Applications/CraftOS-PC.app/Contents/MacOS/craftos as well.
+    mostMakeWrapperArgs = lib.strings.escapeShellArgs ([ "--inherit-argv0"
+    ] ++ (lib.lists.flatten (map
+      # For every script in the `scripts` argument, add the necessary flags to the wrapper
+      (plugin:
+        [
+          # Here we rely on the existence of the `pluginName` passthru
+          # attribute of the script derivation from the `scripts`
+          "--plugin ${plugin}/share/craftos/plugins/${plugin.pluginName}${stdenv.hostPlatform.extensions.sharedLibrary}"
+        ]
+      ) plugins
+    )) ++ extraMakeWrapperArgs)
+    ;
+  in
+    symlinkJoin {
+      name = "craftos-pc-with-plugins-${craftos-pc.version}";
+
+      paths = craftos-pc.all;
+
+      nativeBuildInputs = [ makeWrapper ];
+
+      passthru.unwrapped = craftos-pc;
+
+      postBuild = ''
+        # wrapProgram can't operate on symlinks
+        rm "$out/bin/${craftos-pc.meta.mainProgram}"
+        makeWrapper "${craftos-pc}/bin/${craftos-pc.meta.mainProgram}" "$out/bin/${craftos-pc.meta.mainProgram}" ${mostMakeWrapperArgs}
+      '' + lib.optionalString stdenv.isDarwin ''
+        # wrapProgram can't operate on symlinks
+        rm "$out/Applications/CraftOS-PC.app/Contents/MacOS/craftos"
+        makeWrapper "${craftos-pc}/Applications/CraftOS-PC.app/Contents/MacOS/craftos" "$out/Applications/CraftOS-PC.app/Contents/MacOS/${craftos-pc.meta.mainProgram}" ${mostMakeWrapperArgs}
+      '';
+
+      meta = {
+        inherit (craftos-pc.meta) mainProgram homepage description maintainers;
+      };
+    };
+in
+  lib.makeOverridable wrapper
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 522d94c60319..c9c695e570ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2020,13 +2020,11 @@ with pkgs;
 
   collapseos-cvm = callPackage ../applications/emulators/collapseos-cvm { };
 
-  craftos-pc = callPackage ../applications/emulators/craftos-pc { };
+  craftos-pc-unwrapped = callPackage ../applications/emulators/craftos-pc { };
 
-  darcnes = callPackage ../applications/emulators/darcnes { };
-
-  desmume = callPackage ../applications/emulators/desmume { };
-
-  dgen-sdl = callPackage ../applications/emulators/dgen-sdl { };
+  # Wraps without trigerring a rebuild
+  wrapCraftosPC = callPackage ../applications/emulators/craftos-pc/wrapper.nix { };
+  craftos-pc = wrapCraftosPC craftos-pc-unwrapped { };
 
   dlx = callPackage ../applications/emulators/dlx { };
 
