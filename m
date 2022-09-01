From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-caps-viewer: 3.24 -> 3.25
Date: Thu, 01 Sep 2022 18:52:13 +0000
Message-ID: <189334.patch.04ef0da0cf8a@nixpkgs.nixlore.dev>
In-Reply-To: <189334@nixpkgs.nixlore.dev>
References: <189334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189334/commits/04ef0da0cf8a882add69c7d707b06cdececd228f
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/vulkan-caps-viewer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/graphics/vulkan-caps-viewer/default.nix b/pkgs/tools/graphics/vulkan-caps-viewer/default.nix
index 7b6a43b43331..291c70d8eccf 100644
--- a/pkgs/tools/graphics/vulkan-caps-viewer/default.nix
+++ b/pkgs/tools/graphics/vulkan-caps-viewer/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vulkan-caps-viewer";
-  version = "3.24";
+  version = "3.25";
 
   src = fetchFromGitHub {
     owner = "SaschaWillems";
     repo = "VulkanCapsViewer";
-    rev = "${version}";
-    hash = "sha256-BSydAPZ74rGzW4UA/aqL2K/86NTK/eZqc3MZUbdq7iU=";
+    rev = if version == "3.25" then "${version}_fixed" else version;
+    hash = "sha256-JQMnR9WNR8OtcgVfE5iZebdvZ/JmZNDchET5cK/Bruc=";
     # Note: this derivation strictly requires vulkan-header to be the same it was developed against.
     # To help they put in a git-submodule.
     # It works with older vulkan-loaders.
