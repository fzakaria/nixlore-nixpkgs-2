From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/36] haskell-hasql-queue: disable test suite to fix the build
Date: Wed, 10 Jun 2020 08:56:15 +0000
Message-ID: <90032.patch.8a34e3369e28@nixpkgs.nixlore.dev>
In-Reply-To: <90032@nixpkgs.nixlore.dev>
References: <90032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90032/commits/8a34e3369e2807b076d2282b8ccffb20e75cde41
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests need a running PostgreSQL database.
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 +
 pkgs/development/haskell-modules/configuration-nix.nix          | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 008bd06e23e3..f80787b2c777 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -5848,6 +5848,7 @@ broken-packages:
   - hasql-optparse-applicative
   - hasql-postgres
   - hasql-postgres-options
+  - hasql-queue
   - hasql-simple
   - hastache
   - hastache-aeson
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 46ddf4a048a8..fa0a8e441e9a 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -765,5 +765,6 @@ self: super: builtins.intersectAttrs super {
   # The test suites fail because there's no PostgreSQL database running in our
   # build sandbox.
   postgresql-libpq-notify = dontCheck super.postgresql-libpq-notify;
+  hasql-queue = dontCheck super.hasql-queue;
 
 }
