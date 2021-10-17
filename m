From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_flatpak:_1.10.2_=E2=86=92_1.12.2?=
Date: Sun, 17 Oct 2021 16:04:05 +0000
Message-ID: <141913.c945150846@nixpkgs.nixlore.dev>
In-Reply-To: <141913@nixpkgs.nixlore.dev>
References: <141913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141913#issuecomment-945150846
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, just copied what I had in `git stash`, the test name needs to be adjusted as you noticed.

The failure is actually completely unrelated and it is a [common issue](https://nixos.org/manual/nixpkgs/unstable/#ssec-gnome-common-issues-double-wrapped). I even tried to make sure we do not already use `makeWrapper` to preclude it but forgot to check for `wrapGAppsNoGuiHook`, which uses it internally.

GLib based programs typically get the program name from [`g_get_prgname`](https://docs.gtk.org/glib/func.get_prgname.html), which should respect `argv[0]`. Our wrapper scripts use `exec -a` so that the original `argv[0]` will be used. Unfortunately, when we wrap an already wrapped binary it will break because Linux ignores `-a` flag of `exec` when executing a script.

Reusing the existing wrapper should fix that:

```patch
--- a/pkgs/development/libraries/flatpak/default.nix
+++ b/pkgs/development/libraries/flatpak/default.nix
@@ -179,8 +179,11 @@ stdenv.mkDerivation rec {
     PATH=${lib.makeBinPath [vsc-py]}:$PATH patchShebangs --build subprojects/variant-schema-compiler/variant-schema-compiler
   '';
 
-  postFixup = ''
-    wrapProgram $out/bin/flatpak --set FLATPAK_BINARY flatpak
+  preFixup = ''
+    gappsWrapperArgs+=(
+      # Use flatpak from PATH in exported assets (e.g. desktop files).
+      --set FLATPAK_BINARY flatpak
+    )
   '';
 
   passthru = {
```

https://github.com/flatpak/flatpak/blob/1.12.2/tests/test-basic.sh#L80
