From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_jsonschema: init at unstable-2023-07-23
Date: Wed, 02 Aug 2023 15:19:05 +0000
Message-ID: <246803.patch.9e802d0d323a@nixpkgs.nixlore.dev>
In-Reply-To: <246803@nixpkgs.nixlore.dev>
References: <246803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246803/commits/9e802d0d323a2e4932790fb6081e4472f43faa8f
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 .../sql/postgresql/ext/pg_jsonschema.nix      | 28 +++++++++++++++++++
 pkgs/servers/sql/postgresql/packages.nix      |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_jsonschema.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pg_jsonschema.nix b/pkgs/servers/sql/postgresql/ext/pg_jsonschema.nix
new file mode 100644
index 000000000000..9806e0ffef68
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_jsonschema.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchFromGitHub, postgresql, buildPgrxExtension }:
+
+buildPgrxExtension rec {
+  pname = "pg_jsonschema";
+  version = "unstable-2023-07-23";
+  inherit postgresql;
+
+  src = fetchFromGitHub {
+    owner  = "supabase";
+    repo   = pname;
+    rev    = "13044b7e2ce720e13e91130b4ea674783cf4a583";
+    hash   = "sha256-SxftRBWBZoDtF7mirKSavUJ/vZbWIC3TKy7L66uwQfc=";
+  };
+
+  cargoHash = "sha256-B0gn4DBryB9l27Hi2FMnSZfqwI/pAxCjr3f2t2+m8Og=";
+
+  # FIXME (aseipp): testsuite tries to write files into /nix/store; we'll have
+  # to fix this a bit later.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "JSON Schema Validation for PostgreSQL";
+    homepage    = "https://github.com/supabase/${pname}";
+    maintainers = with maintainers; [ thoughtpolice ];
+    platforms   = postgresql.meta.platforms;
+    license     = licenses.postgresql;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index 790afeed2af9..c7738d257bd9 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -50,6 +50,8 @@ self: super: {
 
     pg_net = super.callPackage ./ext/pg_net.nix { };
 
+    pg_jsonschema = super.callPackage ./ext/pg_jsonschema.nix { };
+
     pgtap = super.callPackage ./ext/pgtap.nix { };
 
     pipelinedb = super.callPackage ./ext/pipelinedb.nix { };
