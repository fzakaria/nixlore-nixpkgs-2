From: "novenary" <streetwalkermc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fontconfig: remove misleading documentation
Date: Wed, 21 Jun 2023 08:17:45 +0000
Message-ID: <238912.patch.ef9832858591@nixpkgs.nixlore.dev>
In-Reply-To: <238912@nixpkgs.nixlore.dev>
References: <238912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238912/commits/ef983285859182b9411792fbf40bc32ee78b17cd
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These seemingly misguided comments were added by 65592837b6e62fb555d6e8c891f347428886c4f2,
and are the source of the confusion in #194594 and #222236.

For reference, Android ships on devices with 400-500 DPI displays, and
still makes use of greyscale anti-aliasing. It does not use subpixel AA
which *does* hit diminishing returns at high resolutions, but can cause
visible artifacts (at 300 DPI, we already have three times more pixels
than a standard density display, catching up with the effective subpixel
resolution of those screens).

For a subjective reference point, I already find subpixel anti-aliasing
ineffective on a ~100 DPI monitor, and the color fringing is noticeable
and intrusive.

According to [1], the v40 TrueType interpreter does not do subpixel
hinting. Instead, it aligns to whole pixels. This helps with sharpness,
and I have no reason to believe that it is harmful at higher
resolutions.
It is still useful on displays that are between standard (96 DPI) and
"retina" (250-300+ DPI) density. These are generally considered high-DPI
because they require scaling. For example, a 14" 1080p laptop, or a 27"
4k monitor are around 150 DPI.

[1]: https://freetype.org/freetype2/docs/hinting/subpixel-hinting.html
---
 nixos/modules/config/fonts/fontconfig.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 2eee5cd34d06..3df5f9fb1a8b 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -299,11 +299,7 @@ in
         antialias = mkOption {
           type = types.bool;
           default = true;
-          description = lib.mdDoc ''
-            Enable font antialiasing. At high resolution (> 200 DPI),
-            antialiasing has no visible effect; users of such displays may want
-            to disable this option.
-          '';
+          description = lib.mdDoc "Enable font antialiasing.";
         };
 
         localConf = mkOption {
@@ -365,9 +361,7 @@ in
             default = true;
             description = lib.mdDoc ''
               Enable font hinting. Hinting aligns glyphs to pixel boundaries to
-              improve rendering sharpness at low resolution. At high resolution
-              (> 200 dpi) hinting will do nothing (at best); users of such
-              displays may want to disable this option.
+              improve rendering sharpness.
             '';
           };
 
