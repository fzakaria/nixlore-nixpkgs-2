From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kermit: use postPatch instead of patchPhase
Date: Sun, 27 Dec 2020 00:36:30 +0000
Message-ID: <107683.patch.a48184dccc8a@nixpkgs.nixlore.dev>
In-Reply-To: <107683@nixpkgs.nixlore.dev>
References: <107683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107683/commits/a48184dccc8a62ac2f4b104e7ea8ea2247fb6cf1
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary to regain the ability to add patches via overrides.
---
 pkgs/tools/misc/kermit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/kermit/default.nix b/pkgs/tools/misc/kermit/default.nix
index ddb51adc6c93..2155b8676bec 100644
--- a/pkgs/tools/misc/kermit/default.nix
+++ b/pkgs/tools/misc/kermit/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
     tar xvzf $src
   '';
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e 's@-I/usr/include/ncurses@@' \
       -e 's@/usr/local@'"$out"@ makefile
   '';
