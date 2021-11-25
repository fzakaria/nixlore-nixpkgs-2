From: "Alexander Krimm" <A.Krimm@gsi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] picoscope: set LANG=C in wrapper
Date: Thu, 25 Nov 2021 18:43:37 +0000
Message-ID: <147394.patch.e248ab379af4@nixpkgs.nixlore.dev>
In-Reply-To: <147394@nixpkgs.nixlore.dev>
References: <147394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147394/commits/e248ab379af438d3b972b8a8b7c3f73b6239978e
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The picoscope application seems to crash for non-english locales. This
overrides the LANG environment variable to C. This does not affect the
language selected in the mono gtk GUI.
---
 pkgs/applications/science/electronics/picoscope/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/picoscope/default.nix b/pkgs/applications/science/electronics/picoscope/default.nix
index 344d54d10a6d..83c8e2c6dd33 100644
--- a/pkgs/applications/science/electronics/picoscope/default.nix
+++ b/pkgs/applications/science/electronics/picoscope/default.nix
@@ -104,7 +104,8 @@ in stdenv.mkDerivation rec {
     makeWrapper "$(command -v mono)" $out/bin/picoscope \
       --add-flags $out/lib/PicoScope.GTK.exe \
       --prefix MONO_PATH : "$MONO_PATH" \
-      --prefix LD_LIBRARY_PATH : "$MONO_PATH"
+      --prefix LD_LIBRARY_PATH : "$MONO_PATH" \
+      --set LANG C
     runHook postInstall
   '';
 
