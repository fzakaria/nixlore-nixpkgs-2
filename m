From: "Juanjo Presa" <github@nadanix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove binding "same" for default font alias
Date: Sun, 12 Jun 2022 14:43:42 +0000
Message-ID: <177411.patch.96e078c9ee8d@nixpkgs.nixlore.dev>
In-Reply-To: <177411@nixpkgs.nixlore.dev>
References: <177411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177411/commits/96e078c9ee8d6278c3add38f60e2bb0f82a0ab4e
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"As far as I can tell, the "same" binding is meant to be a substitution rule: if you want to make, say, "DjvU Sns" actually use "DejaVu Sans".  It does not feel right to use it for the generic sans, sans-serif, and monospace families."

As discussed here: https://lists.sr.ht/~protesilaos/dotfiles/%3C87h75k1s0z.fsf%40nadanix.com%3E
---
 nixos/modules/config/fonts/fontconfig.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 1e68fef7ce74..67676ad8570e 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -89,7 +89,7 @@ let
   defaultFontsConf =
     let genDefault = fonts: name:
       optionalString (fonts != []) ''
-        <alias binding="same">
+        <alias>
           <family>${name}</family>
           <prefer>
           ${concatStringsSep ""
