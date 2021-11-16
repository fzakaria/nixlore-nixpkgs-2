From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree(fix): repair makeFlags to properly reference available C compiler
Date: Tue, 16 Nov 2021 11:06:31 +0000
Message-ID: <146227.patch.040a8541516a@nixpkgs.nixlore.dev>
In-Reply-To: <146227@nixpkgs.nixlore.dev>
References: <146227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146227/commits/040a8541516a4131654512ff3efabbb2d5b9c984
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/tree/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/tree/default.nix b/pkgs/tools/system/tree/default.nix
index 5bfe5c9ac755..12676505ed7c 100644
--- a/pkgs/tools/system/tree/default.nix
+++ b/pkgs/tools/system/tree/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   makeFlags = [
     "prefix=${placeholder "out"}"
     "MANDIR=${placeholder "out"}/share/man/man1"
-    "CC=$CC"
+    "CC:=$(CC)"
     systemFlags
   ];
 
