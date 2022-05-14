From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sile: fix build
Date: Sat, 14 May 2022 19:53:29 +0000
Message-ID: <173061.patch.1a658da84390@nixpkgs.nixlore.dev>
In-Reply-To: <173061@nixpkgs.nixlore.dev>
References: <173061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173061/commits/1a658da843905a21eee930ee33bb0118f1a0f29d
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

f3100dd4e0072cf641d52ae3dc9da959e5335bf9 changed the default interpreter
of Sile to Lua 5.4. Unfortunately, multiple Lua dependencies fail when
building with lua5_4, making Sile to fail to build.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54d17be1214d..cb9a4cbe90e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10281,7 +10281,7 @@ with pkgs;
   silc_server = callPackage ../servers/silc-server { };
 
   sile = callPackage ../tools/typesetting/sile {
-    lua = lua5_4;
+    lua = lua5_3;
   };
 
   silver-searcher = callPackage ../tools/text/silver-searcher { };
