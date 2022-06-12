From: =?utf-8?q?Luis_Qui=C3=B1ones_Requelme?= <lpaandres2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feat: sqlc 1.13 support
Date: Sun, 12 Jun 2022 17:37:32 +0000
Message-ID: <177426.patch.1c33b598c35d@nixpkgs.nixlore.dev>
In-Reply-To: <177426@nixpkgs.nixlore.dev>
References: <177426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177426/commits/1c33b598c35db9e64da2a97760a5f49a00bd1838
X-GitHub-Login: luisnquin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sqlc/default.nix | 35 +++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/development/tools/sqlc/default.nix

diff --git a/pkgs/development/tools/sqlc/default.nix b/pkgs/development/tools/sqlc/default.nix
new file mode 100644
index 000000000000..1fec17fffcb1
--- /dev/null
+++ b/pkgs/development/tools/sqlc/default.nix
@@ -0,0 +1,35 @@
+{ lib, buildGoModule, fetchurl, unzip, postgresql, libpg_query }:
+
+let
+  pg_query_go = fetchurl {
+    url =
+      "https://github.com/pganalyze/pg_query_go/archive/refs/tags/v2.1.0.zip";
+    sha256 = "sha256:0hyfbpgc0qs86qsn5sl7f8lzhhjh8h7y5nwd0p3ha4xwppafqs12";
+  };
+
+in buildGoModule rec {
+  pname = "sqlc";
+  version = "1.13.0";
+
+  src = fetchurl {
+    url =
+      "https://github.com/kyleconroy/sqlc/archive/refs/tags/v${version}.zip";
+    sha256 = "sha256:1f044fv4ibh9wzk8f9hkyi96kqaqxhxh54jkaicy8qavx13d82ds";
+  };
+
+  vendorSha256 = "sha256:0ahxm7i6rd6qj9qpbnh4bwba8wscwjwgkn6xi45lkqr9k2l09zql";
+  proxyVendor = true;
+  nativeBuildInputs = [ libpg_query postgresql unzip ];
+
+  ldflags = [ "-s" "-w" "-X main.version=${version}" ];
+
+  subPackages = [ "cmd/sqlc" ];
+
+  meta = with lib; {
+    description = "sqlc generates fully type-safe idiomatic code from SQL";
+    homepage = "https://sqlc.dev";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ luisnquin ];
+  };
+}
