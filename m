From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] gfxreconstruct: 0.9.18 -> sdk-1.3.243.0
Date: Thu, 04 May 2023 12:54:00 +0000
Message-ID: <229897.patch.bccc39c3204b@nixpkgs.nixlore.dev>
In-Reply-To: <229897@nixpkgs.nixlore.dev>
References: <229897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229897/commits/bccc39c3204b328e5058081131fc823b0ce1fc35
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/vulkan/gfxreconstruct/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/vulkan/gfxreconstruct/default.nix b/pkgs/development/vulkan/gfxreconstruct/default.nix
index 4004be69ffb0..5cbaf8b8e8bd 100644
--- a/pkgs/development/vulkan/gfxreconstruct/default.nix
+++ b/pkgs/development/vulkan/gfxreconstruct/default.nix
@@ -10,6 +10,7 @@
 , libxcb
 , lz4
 , vulkan-loader
+, vulkanVersions
 , xcbutilkeysyms
 , zlib
 , zstd
@@ -17,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gfxreconstruct";
-  version = "0.9.18";
+  version = vulkanVersions.gfxreconstructVersion or vulkanVersions.sdkVersion;
 
   src = fetchFromGitHub {
     owner = "LunarG";
     repo = "gfxreconstruct";
-    rev = "v${version}";
-    hash = "sha256-9MDmeHid/faHeBjBfPgpRMjMMXZeHKP0VZZJtEQgBhs=";
+    rev = vulkanVersions.gfxreconstructRev or vulkanVersions.sdkRev;
+    hash = vulkanVersions.gfxreconstructHash;
     fetchSubmodules = true;
   };
 
