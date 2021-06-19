From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_mangohud:_0.6.1_=E2=86=92_0.6.3?=
Date: Sat, 19 Jun 2021 22:56:10 +0000
Message-ID: <127469.c864473422@nixpkgs.nixlore.dev>
In-Reply-To: <127469@nixpkgs.nixlore.dev>
References: <127469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127469#issuecomment-864473422
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Switched to nvidia, so just now noticing that gpu utilization isn't being displayed, see also

I think that should be fixed by using `addOpenGLRunpath` (see [nvtop](https://github.com/NixOS/nixpkgs/blob/2892b7f640fbc222654fcf2b02886c9ab3bb3e7b/pkgs/tools/system/nvtop/default.nix#L24)). I don't have a Nvidia card to test this with though. Could you confirm if this works?

```patch
diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
index 1015b4cd1bd..66e1dbbc6e8 100644
--- a/pkgs/tools/graphics/mangohud/default.nix
+++ b/pkgs/tools/graphics/mangohud/default.nix
@@ -16,6 +16,7 @@
 , libX11
 , mangohud32
 , vulkan-headers
+, addOpenGLRunpath
 , glslang
 , makeWrapper
 , meson
@@ -105,6 +106,7 @@ in stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    addOpenGLRunpath
     glslang
     makeWrapper
     meson
@@ -132,6 +134,7 @@ in stdenv.mkDerivation rec {
 
   # Support overlaying Vulkan applications without requiring mangohud to be installed
   postFixup = ''
+    addOpenGLRunpath "$out/bin/mangohud"
     wrapProgram "$out/bin/mangohud" \
       --prefix XDG_DATA_DIRS : "$out/share"
   '';

```
