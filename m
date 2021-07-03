From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.datasette-template-sql: init at 1.0.2
Date: Sat, 03 Jul 2021 04:11:55 +0000
Message-ID: <129072.patch.449f84a3f9c0@nixpkgs.nixlore.dev>
In-Reply-To: <129072@nixpkgs.nixlore.dev>
References: <129072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129072/commits/449f84a3f9c09c35b9fe6ec6b34e5b406fc0c625
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datasette/template-sql.nix | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/datasette/template-sql.nix

diff --git a/pkgs/development/python-modules/datasette/template-sql.nix b/pkgs/development/python-modules/datasette/template-sql.nix
new file mode 100644
index 000000000000..c4539cf41b8a
--- /dev/null
+++ b/pkgs/development/python-modules/datasette/template-sql.nix
@@ -0,0 +1,25 @@
+{ buildPythonPackage, fetchFromGitHub, lib,
+  datasette, pytest, pytest-asyncio, sqlite-utils }:
+
+buildPythonPackage rec {
+  pname = "datasette-template-sql";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = pname;
+    rev = version;
+    sha256 = "1ag5f62y445jscxnklcfd84pjinkknmrpk1kmm2j121p7484hrsn";
+  };
+
+  propagatedBuildInputs = [ datasette ];
+
+  checkInputs = [ pytest pytest-asyncio sqlite-utils ];
+
+  meta = with lib; {
+    description = "Datasette plugin for executing SQL queries from templates";
+    homepage = "https://datasette.io/plugins/datasette-template-sql";
+    license = licenses.asl20;
+    maintainers = [ maintainers.MostAwesomeDude ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5eac97ab1891..8e40681e2c57 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1815,6 +1815,8 @@ in {
 
   datasette = callPackage ../development/python-modules/datasette { };
 
+  datasette-template-sql = callPackage ../development/python-modules/datasette/template-sql.nix { };
+
   datashader = callPackage ../development/python-modules/datashader {
     dask = self.dask.override { withExtraComplete = true; };
   };
