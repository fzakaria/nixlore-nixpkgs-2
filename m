From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql_15: init at beta 2
Date: Tue, 09 Aug 2022 07:06:25 +0000
Message-ID: <185751.patch.7d22250605a5@nixpkgs.nixlore.dev>
In-Reply-To: <185751@nixpkgs.nixlore.dev>
References: <185751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185751/commits/7d22250605a591721bcfcf9d24b68c993a7426fe
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.postgresql.org/docs/15/release-15.html
Signed-off-by: Wolfgang Walther <walther@technowledgy.de>
---
 pkgs/servers/sql/postgresql/default.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix         | 1 +
 2 files changed, 10 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 83bdcec73970..72c1e3f6bf96 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -245,4 +245,13 @@ in self: {
     thisAttr = "postgresql_14";
     inherit self;
   };
+
+  postgresql_15 = self.callPackage generic {
+    version = "15beta2";
+    psqlSchema = "15";
+    sha256 = "sha256-L+28WLNw8w5fWfsNzIEoou+akitQ+pMbRC5PonypiDA=";
+    this = self.postgresql_15;
+    thisAttr = "postgresql_15";
+    inherit self;
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb4f26a9956c..82aa08835e87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23015,6 +23015,7 @@ with pkgs;
     postgresql_12
     postgresql_13
     postgresql_14
+    postgresql_15
   ;
   postgresql = postgresql_14.override { this = postgresql; };
   postgresqlPackages = recurseIntoAttrs postgresql.pkgs;
