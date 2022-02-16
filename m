From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty's diff kitten does not perform syntax-highlighting
Date: Wed, 16 Feb 2022 19:21:50 +0000
Message-ID: <157469.c1042070929@nixpkgs.nixlore.dev>
In-Reply-To: <157469@nixpkgs.nixlore.dev>
References: <157469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157469#issuecomment-1042070929
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to fix this. I tried various things and none of them worked. Here is what I think might be my best attempt:
```diff
diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
index cca7e7eb9b9..84649226036 100644
--- a/pkgs/applications/terminal-emulators/kitty/default.nix
+++ b/pkgs/applications/terminal-emulators/kitty/default.nix
@@ -21,7 +21,11 @@
 }:
 
 with python3Packages;
-buildPythonApplication rec {
+let
+  pythonEnv = python3.withPackages (ps: with ps; [
+    pygments
+  ]);
+in buildPythonApplication rec {
   pname = "kitty";
   version = "0.24.2";
   format = "other";
@@ -38,6 +42,7 @@ buildPythonApplication rec {
     ncurses
     lcms2
     librsync
+    pythonEnv
   ] ++ lib.optionals stdenv.isDarwin [
     Cocoa
     CoreGraphics
@@ -46,7 +51,6 @@ buildPythonApplication rec {
     Kernel
     OpenGL
     libpng
-    python3
     zlib
   ] ++ lib.optionals (stdenv.isDarwin && (builtins.hasAttr "UserNotifications" darwin.apple_sdk.frameworks)) [
     darwin.apple_sdk.frameworks.UserNotifications
```
Unfortunately I get the following error message during the `pythonCatchConflictsPhase`:
```
Found duplicated packages in closure for dependency 'Pygments': 
  Pygments 2.11.2 (/nix/store/gbf49l0yh2m0n4jfjdn69m2glrdmwsfs-python3.9-Pygments-2.11.2/lib/python3.9/site-packages)
  Pygments 2.11.2 (/nix/store/a2qia04jpirhq8mb2r1lx2k59ldp5hh4-python3-3.9.10-env/lib/python3.9/site-packages)
Found duplicated packages in closure for dependency 'docutils': 
  docutils 0.17.1 (/nix/store/xrpp2bqa7cijdcxvl5dc67rbzpyw23f9-python3.9-docutils-0.17.1/lib/python3.9/site-packages)
  docutils 0.17.1 (/nix/store/a2qia04jpirhq8mb2r1lx2k59ldp5hh4-python3-3.9.10-env/lib/python3.9/site-packages)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```
If anyone knows how to fix this, please create a PR or give me a hint.
