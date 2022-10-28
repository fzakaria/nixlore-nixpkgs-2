From: "Daniel Gollings" <daniel@keana.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sqlboiler: init at 4.13.0
Date: Fri, 28 Oct 2022 11:20:25 +0000
Message-ID: <198259.patch.6ad329c9190d@nixpkgs.nixlore.dev>
In-Reply-To: <198259@nixpkgs.nixlore.dev>
References: <198259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198259/commits/6ad329c9190db8994809d5880474eb1bcda0a65d
X-GitHub-Login: DGollings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/sqlboiler/default.nix      | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/tools/database/sqlboiler/default.nix

diff --git a/pkgs/development/tools/database/sqlboiler/default.nix b/pkgs/development/tools/database/sqlboiler/default.nix
new file mode 100644
index 000000000000..81e9d1581d6d
--- /dev/null
+++ b/pkgs/development/tools/database/sqlboiler/default.nix
@@ -0,0 +1,36 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "sqlboiler";
+  version = "4.13.0";
+
+  src = fetchFromGitHub {
+    owner = "volatiletech";
+    repo = "sqlboiler";
+    rev = "v${version}";
+    sha256 = "sha256-vSHr6c06d0b6ZF0YlBAIE7NvBqvcn+phoRlFvP5nlUM=";
+  };
+
+  vendorSha256 = "sha256-r8lvsmzo0uiPqSPq2WX7ZMMrl+zYj+c6bta4CGgnUG8";
+
+  preCheck = ''
+     # attempts to run go mod tidy
+    rm -v boilingcore/boilingcore_test.go || true
+
+    # attempts to access a running testdb which does not exist
+    rm -v drivers/sqlboiler-mssql/driver/mssql_test.go \
+    drivers/sqlboiler-mysql/driver/mysql_test.go \
+    drivers/sqlboiler-sqlite3/driver/sqlite3_test.go \
+    drivers/sqlboiler-psql/driver/psql_test.go || true
+  '';
+
+  meta = with lib; {
+    description = "SQLBoiler is a tool to generate a Go ORM tailored to your database schema.";
+    homepage = https://github.com/volatiletech/sqlboiler;
+    changelog = "https://github.com/volatiletech/sqlboiler/blob/v${version}/CHANGELOG.md";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ dgollings ];
+    platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "sqlboiler";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97a851414018..303eb72e1d93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17628,6 +17628,8 @@ with pkgs;
 
   spruce = callPackage ../development/tools/misc/spruce {};
 
+  sqlboiler = callPackage ../development/tools/database/sqlboiler { };
+
   sqlc = callPackage ../development/tools/database/sqlc { };
 
   sqlcheck = callPackage ../development/tools/database/sqlcheck { };
