From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree: fix cross-compile
Date: Sat, 13 Nov 2021 18:32:00 +0000
Message-ID: <145780.patch.bbc5688e8f67@nixpkgs.nixlore.dev>
In-Reply-To: <145780@nixpkgs.nixlore.dev>
References: <145780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145780/commits/bbc5688e8f674aeeefd1070519bbe88c7bf63a47
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be makeFlagsArray not makeFlags
---
 pkgs/tools/system/tree/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/tree/default.nix b/pkgs/tools/system/tree/default.nix
index 0b19bd576874..78341e968184 100644
--- a/pkgs/tools/system/tree/default.nix
+++ b/pkgs/tools/system/tree/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     sed -i Makefile -e 's|^OBJS=|OBJS=$(EXTRA_OBJS) |'
-    makeFlags+=("CC=$CC")
+    makeFlagsArray+=("CC=$CC")
   '';
 
   makeFlags = [
