From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pgadmin: Don't use override on sqlalchemy fetcher
Date: Thu, 06 Apr 2023 00:47:11 +0000
Message-ID: <224916.patch.c708069ce5ab@nixpkgs.nixlore.dev>
In-Reply-To: <224916@nixpkgs.nixlore.dev>
References: <224916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224916/commits/c708069ce5ab7e447a7cf428a56c829f961a4d0f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is prone to errors, when we switch around the fetcher used in the
original derivation.
---
 pkgs/tools/admin/pgadmin/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
index f488c5dcee5a..8e533409d72d 100644
--- a/pkgs/tools/admin/pgadmin/default.nix
+++ b/pkgs/tools/admin/pgadmin/default.nix
@@ -74,7 +74,8 @@ let
     # flask-sqlalchemy 2.5.1 is incompatible with sqlalchemy > 1.4.45
     sqlalchemy = prev.sqlalchemy.overridePythonAttrs (oldAttrs: rec {
       version = "1.4.45";
-      src = oldAttrs.src.override {
+      src = prev.fetchPypi {
+        inherit (oldAttrs) pname;
         inherit version;
         hash = "sha256-/WmFCGAJOj9p/v4KtW0EHt/f4YUQtT2aLq7LovFfp5U=";
       };
