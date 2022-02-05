From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emojipick: etc
Date: Sat, 05 Feb 2022 01:01:52 +0000
Message-ID: <158187.patch.32683db80d13@nixpkgs.nixlore.dev>
In-Reply-To: <158187@nixpkgs.nixlore.dev>
References: <158187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158187/commits/32683db80d132a6c43e500ff1c9df93a6cc0e6ec
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clean up
---
 pkgs/applications/misc/emojipick/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/emojipick/default.nix b/pkgs/applications/misc/emojipick/default.nix
index d77e5877cdf3..9c28c98bf047 100644
--- a/pkgs/applications/misc/emojipick/default.nix
+++ b/pkgs/applications/misc/emojipick/default.nix
@@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation {
 
   # Patch configuration
   # notify-send has to be patched in a bash file
-  postPatch = with lib.strings; ''
+  postPatch = ''
     substituteInPlace emojipick \
       --replace "use_rofi=0" "use_rofi=${boolToInt emojipick-use-rofi}" \
       --replace "copy_to_clipboard=1" "copy_to_clipboard=${boolToInt emojipick-copy-to-clipboard}" \
@@ -41,12 +41,11 @@ stdenvNoCC.mkDerivation {
       --replace "print_emoji=1" "print_emoji=${boolToInt emojipick-print-emoji}" \
       --replace "font_family='\"Noto Color Emoji\"'" "font_family='\"${emojipick-font-family}\"'" \
       --replace 'font_size="18"' 'font_size="${emojipick-font-size}"' \
-      ${optionalString emojipick-use-rofi "--replace 'rofi ' '${rofi}/bin/rofi '"} \
+      ${lib.optionalString emojipick-use-rofi "--replace 'rofi ' '${rofi}/bin/rofi '"} \
       --replace notify-send ${libnotify}/bin/notify-send
-
   '';
 
-  buildInputs = with lib.lists; [
+  buildInputs = [
     python3
     xclip
     libnotify
