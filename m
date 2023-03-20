From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/console: let the kernel pick the default font
Date: Mon, 20 Mar 2023 18:35:40 +0000
Message-ID: <222236.patch.39c344c893bd@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236/commits/39c344c893bdb55a64c25765612c60edd415a28b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/console.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 7c8a45bc5318..1e8bb78f302d 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -46,13 +46,11 @@ in
 
     font = mkOption {
       type = with types; nullOr (either str path);
-      default = "Lat2-Terminus16";
+      default = null;
       example = "LatArCyrHeb-16";
       description = mdDoc ''
-        The font used for the virtual consoles.  Leave empty to use
-        whatever the {command}`setfont` program considers the
-        default font.
-        Can be either a font name or a path to a PSF font file.
+        The font used for the virtual consoles.
+        Can be `null`, a font name, or a path to a PSF font file.
 
         Use `null` to let the kernel choose a built-in font.
         The default is 8x16, and, as of Linux 5.3, Terminus 32 bold for display
