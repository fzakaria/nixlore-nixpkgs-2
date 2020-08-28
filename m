From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnvim: fix pixbuf issues
Date: Fri, 28 Aug 2020 16:27:46 +0000
Message-ID: <96552.patch.963d12f3aeca@nixpkgs.nixlore.dev>
In-Reply-To: <96552@nixpkgs.nixlore.dev>
References: <96552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96552/commits/963d12f3aecab7a1533cc093be6bf81e1137b29c
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/gnvim/wrapper.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/neovim/gnvim/wrapper.nix b/pkgs/applications/editors/neovim/gnvim/wrapper.nix
index e16fe8a8adc7..d56d86f75d29 100644
--- a/pkgs/applications/editors/neovim/gnvim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/gnvim/wrapper.nix
@@ -1,4 +1,4 @@
-{ stdenv, gnvim-unwrapped, neovim, makeWrapper }:
+{ stdenv, gnvim-unwrapped, neovim, makeWrapper, wrapGAppsHook, librsvg, gdk_pixbuf }:
 
 stdenv.mkDerivation {
   pname = "gnvim";
@@ -12,9 +12,11 @@ stdenv.mkDerivation {
       --prefix PATH : "${neovim}/bin" \
       --set GNVIM_RUNTIME_PATH "${gnvim-unwrapped}/share/gnvim/runtime"
   '' else ''
+
     makeWrapper '${gnvim-unwrapped}/bin/gnvim' "$out/bin/gnvim" \
       --prefix PATH : "${neovim}/bin" \
-      --set GNVIM_RUNTIME_PATH "${gnvim-unwrapped}/share/gnvim/runtime"
+      --set GNVIM_RUNTIME_PATH "${gnvim-unwrapped}/share/gnvim/runtime" \
+      ''${gappsWrapperArgs[@]}
 
     mkdir -p "$out/share"
     ln -s '${gnvim-unwrapped}/share/icons' "$out/share/icons"
@@ -30,8 +32,13 @@ stdenv.mkDerivation {
 
   preferLocalBuild = true;
 
+  # prevent double wrapping
+  dontWrapGApps = true;
+  # With strictDeps, wrapGAppsHook & co. do not pick up the dependencies correctly.
+  strictDeps = false;
   nativeBuildInputs = [
     makeWrapper
+    wrapGAppsHook
   ];
 
   passthru.unwrapped = gnvim-unwrapped;
