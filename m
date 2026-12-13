From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swayfx-unwrapped: fix build with libinput 1.32.0
Date: Sun, 13 Dec 2026 13:45:09 +0000
Message-ID: <601865.patch.849c689178fe@nixpkgs.nixlore.dev>
In-Reply-To: <601865@nixpkgs.nixlore.dev>
References: <601865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601865/commits/849c689178fe32e040f662f945495578329a5fb7
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swayfx-unwrapped/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sw/swayfx-unwrapped/package.nix b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
index 47138b046048..b48af8c2a4e1 100644
--- a/pkgs/by-name/sw/swayfx-unwrapped/package.nix
+++ b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
@@ -28,6 +28,7 @@
   wlroots_0_20,
   testers,
   nixosTests,
+  fetchpatch2,
   # Used by the NixOS module:
   isNixOS ? false,
   enableXWayland ? true,
@@ -56,6 +57,13 @@ stdenv.mkDerivation (finalAttrs: {
   separateDebugInfo = true;
 
   patches = [
+    # remove once https://github.com/swaywm/sway/commit/1652c54b73f67df17b7b4ab0b0f7048204aa8104 lands in swayfx
+    (fetchpatch2 {
+      name = "swayfx-handle-LIBINPUT_CONFIG_SCROLL_CIRCULAR";
+      url = "https://github.com/swaywm/sway/commit/1652c54b73f67df17b7b4ab0b0f7048204aa8104.diff";
+      hash = "sha256-0H194yTiqRhJVRRAlD/SxgvVq0Bl46h+vYGb45PYv2U=";
+    })
+
     ./load-configuration-from-etc.patch
 
     (replaceVars ./fix-paths.patch {
