From: "Mahmoud Ayman" <mahmoudk1000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] anki-bin: add new dependencies
Date: Fri, 05 May 2023 20:37:35 +0000
Message-ID: <230187.patch.0b17518ffef7@nixpkgs.nixlore.dev>
In-Reply-To: <230187@nixpkgs.nixlore.dev>
References: <230187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230187/commits/0b17518ffef7b927d523d1dbce0009de0914c6e2
X-GitHub-Login: selmison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
index a4e4db4f7b25..dab92aa97d60 100644
--- a/pkgs/games/anki/bin.nix
+++ b/pkgs/games/anki/bin.nix
@@ -55,7 +55,7 @@ let
     name = null; # Appimage sets it to "appimage-env"
 
     # Dependencies of anki
-    targetPkgs = pkgs: (with pkgs; [ xorg.libxkbfile krb5 ]);
+    targetPkgs = pkgs: (with pkgs; [ xorg.libxkbfile xcb-util-cursor-HEAD krb5 ]);
 
     runScript = writeShellScript "anki-wrapper.sh" ''
       exec ${unpacked}/bin/anki ${ lib.strings.escapeShellArgs commandLineArgs }
