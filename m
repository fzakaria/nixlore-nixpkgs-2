From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] nimPackages.npeg: disable threads
Date: Wed, 02 Aug 2023 14:41:53 +0000
Message-ID: <246800.patch.b7aac166a9b2@nixpkgs.nixlore.dev>
In-Reply-To: <246800@nixpkgs.nixlore.dev>
References: <246800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246800/commits/b7aac166a9b26b178f50fa92650a33bd9efe41de
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/nim-packages/npeg/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/nim-packages/npeg/default.nix b/pkgs/development/nim-packages/npeg/default.nix
index c869ff60f6a5..7969dfb38df3 100644
--- a/pkgs/development/nim-packages/npeg/default.nix
+++ b/pkgs/development/nim-packages/npeg/default.nix
@@ -9,6 +9,7 @@ buildNimPackage rec {
     rev = version;
     hash = "sha256-kN91cp50ZL4INeRWqwrRK6CAkVXUq4rN4YlcN6WL/3Y=";
   };
+  nimFlags = [ "--threads:off" ];
   meta = src.meta // {
     description = "NPeg is a pure Nim pattern matching library";
     maintainers = with lib.maintainers; [ ehmry ];
