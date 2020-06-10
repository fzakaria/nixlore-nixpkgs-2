From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/36] haskell-postgresql-pure: disable test suite to fix the build
Date: Wed, 10 Jun 2020 08:56:16 +0000
Message-ID: <90032.patch.d60fe7154065@nixpkgs.nixlore.dev>
In-Reply-To: <90032@nixpkgs.nixlore.dev>
References: <90032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90032/commits/d60fe7154065001b78ff4ec952d81e3f399075c3
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests need a running PostgreSQL database.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index fa0a8e441e9a..9f1bdb147934 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -764,7 +764,8 @@ self: super: builtins.intersectAttrs super {
 
   # The test suites fail because there's no PostgreSQL database running in our
   # build sandbox.
-  postgresql-libpq-notify = dontCheck super.postgresql-libpq-notify;
   hasql-queue = dontCheck super.hasql-queue;
+  postgresql-libpq-notify = dontCheck super.postgresql-libpq-notify;
+  postgresql-pure = dontCheck super.postgresql-pure;
 
 }
