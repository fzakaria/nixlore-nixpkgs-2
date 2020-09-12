From: "William Kral" <william.kral@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytree: fix build
Date: Sat, 12 Sep 2020 17:53:52 +0000
Message-ID: <97854.patch.db7c226abd52@nixpkgs.nixlore.dev>
In-Reply-To: <97854@nixpkgs.nixlore.dev>
References: <97854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97854/commits/db7c226abd5230a7ee90055c898fbec4bad0a8b7
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0a10ec483bd9ffd85552176bbec13869cd639872)
---
 pkgs/tools/misc/ytree/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/tools/misc/ytree/default.nix b/pkgs/tools/misc/ytree/default.nix
index 0400e59d22ff..b8818ba6e5e3 100644
--- a/pkgs/tools/misc/ytree/default.nix
+++ b/pkgs/tools/misc/ytree/default.nix
@@ -22,16 +22,6 @@ stdenv.mkDerivation rec {
     substituteInPlace Makefile --replace 'gzip' 'gzip -n'
   '';
 
-  preBuild = ''
-    makeFlagsArray+=(CC="cc"
-                     ADD_CFLAGS=""
-                     COLOR="-DCOLOR_SUPPORT"
-                     CLOCK="-DCLOCK_SUPPORT"
-                     READLINE="-DREADLINE_SUPPORT"
-                     CFLAGS="-D_GNU_SOURCE -DWITH_UTF8 $(ADD_CFLAGS) $(COLOR) $(CLOCK) $(READLINE)"
-                     LDFLAGS="-lncursesw -lreadline")
-  '';
-
   installFlags = [ "DESTDIR=${placeholder "out"}" ];
 
   preInstall = ''
