From: "Tobias Naumann" <tobias.naumann@iml.fraunhofer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stm32cubemx: 6.6.1 -> 6.7.0
Date: Tue, 31 Jan 2023 19:20:06 +0000
Message-ID: <213834.patch.20a264b14283@nixpkgs.nixlore.dev>
In-Reply-To: <213834@nixpkgs.nixlore.dev>
References: <213834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213834/commits/20a264b14283d53afb831b76a8d2c3f96871fcca
X-GitHub-Login: DrTobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes available at https://community.st.com/s/feed/0D53W00001yFCKTSA4

The jdk11 note has been updated to inform that the initial issue seems
to be resolved but at least one other issue has been found with JDK19.
---
 .../embedded/stm32/stm32cubemx/default.nix         | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/embedded/stm32/stm32cubemx/default.nix b/pkgs/development/embedded/stm32/stm32cubemx/default.nix
index c2bdbcd038e2..83e3bd5da428 100644
--- a/pkgs/development/embedded/stm32/stm32cubemx/default.nix
+++ b/pkgs/development/embedded/stm32/stm32cubemx/default.nix
@@ -1,19 +1,21 @@
 { lib, stdenv, makeDesktopItem, copyDesktopItems, icoutils, fdupes, imagemagick, jdk11, fetchzip }:
-# TODO: JDK16 causes STM32CubeMX to crash right now, so we fixed the version to JDK11
-# This may be fixed in a future version of STM32CubeMX. This issue has been reported to ST:
+# TODO: Since be1392dbd9debfe1d9a72b6aeb01a7a3c625623f, this package uses JDK11 because there have
+# been issues with JDK16 at that time. The issue that caused the program to crash at startup:
 # https://community.st.com/s/question/0D53W00000jnOzPSAU/stm32cubemx-crashes-on-launch-with-openjdk16
-# If you're updating this derivation, check the link above to see if it's been fixed upstream
-# and try replacing all occurrences of jdk11 with jre and test whether it works.
+# This seems to have been resolved but code generation to EWARM and MDK-ARM failed with JDK19 which
+# was the newest JDK then..Therefore, JDK11 was kept.
+# If you're updating this derivation, check if all issues with the newest JDK have been resolved by
+# replacing all occurrences of jdk11 with jdk. If so, keep that change.
 let
   iconame = "STM32CubeMX";
 in
 stdenv.mkDerivation rec {
   pname = "stm32cubemx";
-  version = "6.6.1";
+  version = "6.7.0";
 
   src = fetchzip {
     url = "https://sw-center.st.com/packs/resource/library/stm32cube_mx_v${builtins.replaceStrings ["."] [""] version}-lin.zip";
-    sha256 = "sha256-NfJMXHQ7JXzRSdOAYfx2t0xsi/w2S5FK3NovcsDOi+E=";
+    sha256 = "sha256-PX8Fw8XK4WXAs9oRDYS5exUTP74Bdkt7dA9sP8VpLzM=";
     stripRoot = false;
   };
 
