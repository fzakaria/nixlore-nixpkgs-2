From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/sway: Stop installing rxvt-unicode by default
Date: Thu, 06 May 2021 14:13:23 +0000
Message-ID: <121925.patch.a268b5a7a0d5@nixpkgs.nixlore.dev>
In-Reply-To: <121925@nixpkgs.nixlore.dev>
References: <121925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121925/commits/a268b5a7a0d574189cda66be54575c93e35cba23
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was done only for backward compatibility and is not required by the
default configuration anymore. Unfortunately this might be a breaking
change for some users.
---
 nixos/modules/programs/sway.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
index de0b234a6316..ce34e81267e6 100644
--- a/nixos/modules/programs/sway.nix
+++ b/nixos/modules/programs/sway.nix
@@ -91,10 +91,9 @@ in {
       type = with types; listOf package;
       default = with pkgs; [
         swaylock swayidle alacritty dmenu
-        rxvt-unicode # For backward compatibility (old default terminal)
       ];
       defaultText = literalExample ''
-        with pkgs; [ swaylock swayidle rxvt-unicode alacritty dmenu ];
+        with pkgs; [ swaylock swayidle alacritty dmenu ];
       '';
       example = literalExample ''
         with pkgs; [
