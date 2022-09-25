From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite: disable obsolete features at compile-time
Date: Sun, 25 Sep 2022 11:16:33 +0000
Message-ID: <192877.patch.bad614bb26fd@nixpkgs.nixlore.dev>
In-Reply-To: <192877@nixpkgs.nixlore.dev>
References: <192877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192877/commits/bad614bb26fd31125a12953588a8628a256b8882
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sqlite/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 0c90d2a70602..c434575cbeb8 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -54,6 +54,8 @@ stdenv.mkDerivation rec {
     "-DSQLITE_SECURE_DELETE"
     "-DSQLITE_MAX_VARIABLE_NUMBER=250000"
     "-DSQLITE_MAX_EXPR_DEPTH=10000"
+    "-DSQLITE_OMIT_DEPRECATED"
+    "-DSQLITE_OMIT_SHARED_CACHE"
   ] ++ lib.optionals enableDeserialize [
     # Can be removed in v3.36+, as this will become the default
     "-DSQLITE_ENABLE_DESERIALIZE"
