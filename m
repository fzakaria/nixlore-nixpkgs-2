From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: apply patch to fix gallium-xa detection
Date: Sun, 11 Jun 2023 23:22:36 +0000
Message-ID: <237265.patch.7fe86c3911ab@nixpkgs.nixlore.dev>
In-Reply-To: <237265@nixpkgs.nixlore.dev>
References: <237265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237265/commits/7fe86c3911ab6dfb20f6ef5b673d24f509a42d6e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit applies a patch submitted upstream that allows mesa's
meson to set `gallium-xa` automatically depending on (a large number
of) other features' enablement/disablement.

  https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/23581

In order to get mesa to do this detection for us, we must use
`mesonAutoFeatures="auto"` for mesa; otherwise it cannot distinguish
between `auto` and `enabled`.

Without this commit, mesa does not make it past the configurePhase
on powerpc64le.
---
 pkgs/development/libraries/mesa/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 38afcd174db3..45d4ecffc7f7 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -134,6 +134,12 @@ self = stdenv.mkDerivation {
 
     ./opencl.patch
     ./disk_cache-include-dri-driver-path-in-cache-key.patch
+
+    (fetchpatch {
+      # mesa: automatically detect gallium-xa
+      url = "https://gitlab.freedesktop.org/mesa/mesa/-/commit/35b440ead5e0713838985361715cc768cfe5f5bc.diff";
+      hash = "sha256-bDyHhFa0yCZNw/GwuW4EvcsfqvDcgNdg6j/WbAaC3Uc=";
+    })
   ];
 
   postPatch = ''
@@ -214,6 +220,13 @@ self = stdenv.mkDerivation {
     "-Dvideo-codecs=h264dec,h264enc,h265dec,h265enc,vc1dec"
   ++ lib.optional (vulkanLayers != []) "-D vulkan-layers=${builtins.concatStringsSep "," vulkanLayers}";
 
+  # setting mesonAutoFeatures="disabled" breaks mesa's ability to
+  # resolve defaults that depend on multiple features (for example,
+  # gallium-xa should be disabled if *none of* a certain set of
+  # drivers are enabled) and would require us to replicate that
+  # defaulting logic here in nixpkgs and also keep it in sync.
+  mesonAutoFeatures = "auto";
+
   buildInputs = with xorg; [
     expat llvmPackages.libllvm libglvnd xorgproto
     libX11 libXext libxcb libXt libXfixes libxshmfence libXrandr
