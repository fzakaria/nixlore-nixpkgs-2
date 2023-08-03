From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] guile-ncurses: support more platforms
Date: Thu, 03 Aug 2023 17:43:53 +0000
Message-ID: <247011.patch.ff6e7e426fd8@nixpkgs.nixlore.dev>
In-Reply-To: <247011@nixpkgs.nixlore.dev>
References: <247011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247011/commits/ff6e7e426fd816535ac018a5ccc7117d37a088c3
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/guile-modules/guile-ncurses/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/guile-modules/guile-ncurses/default.nix b/pkgs/development/guile-modules/guile-ncurses/default.nix
index 1e6418b0c3c7..abfa144ee57c 100644
--- a/pkgs/development/guile-modules/guile-ncurses/default.nix
+++ b/pkgs/development/guile-modules/guile-ncurses/default.nix
@@ -36,6 +36,9 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  # Undefined symbols for architecture arm64: "_u32_conv_from_encoding"
+  env.NIX_LDFLAGS = "-lunistring";
+
   # XXX: 1 of 65 tests failed.
   doCheck = false;
 
@@ -50,6 +53,6 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ vyp ];
-    platforms = platforms.gnu ++ platforms.linux;
+    platforms = guile.meta.platforms;
   };
 }
