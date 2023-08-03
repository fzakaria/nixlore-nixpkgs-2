From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/options: strip superfluous trailing dots from enable options
Date: Thu, 03 Aug 2023 11:54:07 +0000
Message-ID: <246951.patch.8177e8c79564@nixpkgs.nixlore.dev>
In-Reply-To: <246951@nixpkgs.nixlore.dev>
References: <246951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246951/commits/8177e8c7956487acae9b3de3be125f39f304c57c
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index c42bc1e6c67e..4439523fda98 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -32,6 +32,7 @@ let
   inherit (lib.strings)
     concatMapStrings
     concatStringsSep
+    removeSuffix
     ;
   inherit (lib.types)
     mkOptionType
@@ -100,7 +101,7 @@ rec {
     name: mkOption {
     default = false;
     example = true;
-    description = "Whether to enable ${name}.";
+    description = "Whether to enable ${removeSuffix "." (removeSuffix "\n" name)}.";
     type = lib.types.bool;
   };
 
