From: "Andrey Golovizin" <ag@sologoc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dictd-dbs: add dontUnpack = true
Date: Tue, 03 Aug 2021 10:15:25 +0000
Message-ID: <132531.patch.ca06b2e124a9@nixpkgs.nixlore.dev>
In-Reply-To: <132531@nixpkgs.nixlore.dev>
References: <132531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132531/commits/ca06b2e124a900cd0efa2381fa20c575447c5883
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the "variable $src or $srcs should point to the source" error.
---
 pkgs/servers/dict/dictd-db-collector.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/dict/dictd-db-collector.nix b/pkgs/servers/dict/dictd-db-collector.nix
index faf0fd24831c..a0ad507c4664 100644
--- a/pkgs/servers/dict/dictd-db-collector.nix
+++ b/pkgs/servers/dict/dictd-db-collector.nix
@@ -78,5 +78,6 @@ stdenv.mkDerivation {
 
   buildInputs = [ dict ];
 
+  dontUnpack = true;
   inherit installPhase;
 })
