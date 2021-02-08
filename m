From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "alsa-plugins: don't build with libjack2 support when cross-compiling"
Date: Mon, 08 Feb 2021 15:01:13 +0000
Message-ID: <112405.patch.1690c5ddf8aa@nixpkgs.nixlore.dev>
In-Reply-To: <112405@nixpkgs.nixlore.dev>
References: <112405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112405/commits/1690c5ddf8aad602fc5758de21f6c035f5930a79
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 033cfcce150fb295274a08c1e18dbdfd4ec110c5, which is
no longer necessary because libjack2 can now be cross-compiled.
---
 pkgs/os-specific/linux/alsa-plugins/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/alsa-plugins/default.nix b/pkgs/os-specific/linux/alsa-plugins/default.nix
index 602d42781836..09dbdbc9b6fb 100644
--- a/pkgs/os-specific/linux/alsa-plugins/default.nix
+++ b/pkgs/os-specific/linux/alsa-plugins/default.nix
@@ -15,8 +15,7 @@ stdenv.mkDerivation rec {
   buildInputs =
     [ alsaLib libogg ]
     ++ lib.optional (libpulseaudio != null) libpulseaudio
-    # https://github.com/NixOS/nixpkgs/issues/96548
-    ++ lib.optional (libjack2 != null && (stdenv.buildPlatform == stdenv.hostPlatform)) libjack2;
+    ++ lib.optional (libjack2 != null) libjack2;
 
   meta = with lib; {
     description = "Various plugins for ALSA";
