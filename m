From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] services.postgres: add initialScript example
Date: Thu, 17 Aug 2023 18:41:34 +0000
Message-ID: <249792.patch.b53c715e504f@nixpkgs.nixlore.dev>
In-Reply-To: <249792@nixpkgs.nixlore.dev>
References: <249792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249792/commits/b53c715e504fa1a2a3c2f252a0d714170b03f92d
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgresql.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 9e12227fc753..7b30360590ec 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -130,6 +130,11 @@ in
       initialScript = mkOption {
         type = types.nullOr types.path;
         default = null;
+        example = literalExpression ''
+          pkgs.writeText "init-sql-script" '''
+            alter user postgres with password 'myPassword';
+          ''';'';
+
         description = lib.mdDoc ''
           A file containing SQL statements to execute on first startup.
         '';
