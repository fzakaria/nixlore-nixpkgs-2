From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresPackages.pg_graphql: init at 1.2.2
Date: Thu, 15 Jun 2023 10:24:29 +0000
Message-ID: <237902.patch.699045f3639b@nixpkgs.nixlore.dev>
In-Reply-To: <237902@nixpkgs.nixlore.dev>
References: <237902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237902/commits/699045f3639bb356f0d9a215efd016d48d327bbb
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/sql/postgresql/ext/pg_graphql.nix | 42 +++++++++++++++++++
 pkgs/servers/sql/postgresql/packages.nix      |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_graphql.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pg_graphql.nix b/pkgs/servers/sql/postgresql/ext/pg_graphql.nix
new file mode 100644
index 000000000000..2b788072bcdf
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_graphql.nix
@@ -0,0 +1,42 @@
+{ lib
+, fetchFromGitHub
+, buildPgrxExtension
+, postgresql
+, nix-update-script
+}:
+let
+  version = "1.2.2";
+in
+buildPgrxExtension rec {
+  inherit postgresql version;
+
+  pname = "pg_graphql";
+
+  src = fetchFromGitHub {
+    owner = "supabase";
+    repo = "pg_graphql";
+    rev = "v${version}";
+    hash = "sha256-SKbUDasdhz/L5UDyMH4gXmFfHHhGx81H90gfIclGwjU=";
+  };
+
+  cargoHash = "sha256-wDgxk6xaX0LfnXkGtYLcDMOJZ5yxAHu9Kf+NxswayHk=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  # figure out how to do testing properly https://github.com/supabase/pg_graphql/issues/369
+  doCheck = false;
+
+  meta = with lib; {
+    description = "GraphQL support for PostgreSQL";
+    homepage = "https://supabase.github.io/pg_graphql";
+    maintainers = with maintainers; [ happysalada ];
+    # on darwin: Undefined symbols for architecture x86_64: "_MemoryContextDelete"
+    platforms = platforms.linux;
+    license = licenses.asl20;
+
+    # this wasn't released before postgres 14 so taking no chances there, but most likely it can be relaxed.
+    broken = versionOlder postgresql.version "14";
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index 8a8fd8cca563..60ef73ea0682 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -16,6 +16,8 @@ self: super: {
 
     pg_ed25519 = super.callPackage ./ext/pg_ed25519.nix { };
 
+    pg_graphql = super.callPackage ./ext/pg_graphql.nix { };
+
     pg_hint_plan = super.callPackage ./ext/pg_hint_plan.nix { };
 
     pg_ivm = super.callPackage ./ext/pg_ivm.nix { };
