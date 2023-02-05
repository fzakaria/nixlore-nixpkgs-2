From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyodbc: add unixODBC to nativeBuildInputs
Date: Sun, 05 Feb 2023 17:40:21 +0000
Message-ID: <214793.patch.754c99498b85@nixpkgs.nixlore.dev>
In-Reply-To: <214793@nixpkgs.nixlore.dev>
References: <214793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214793/commits/754c99498b85a441170f9097b900195312122d4d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its executable odbc_config is called in setup.py.
---
 pkgs/development/python-modules/pyodbc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pyodbc/default.nix b/pkgs/development/python-modules/pyodbc/default.nix
index 5b8656bbe19f..d3e7faf03cd3 100644
--- a/pkgs/development/python-modules/pyodbc/default.nix
+++ b/pkgs/development/python-modules/pyodbc/default.nix
@@ -18,6 +18,10 @@ buildPythonPackage rec {
     hash = "sha256-krmvSOi5KEVbyLlL89oFdR+uwJMqEe7iN8GJxtQ55cg=";
   };
 
+  nativeBuildInputs = [
+    unixODBC  # for odbc_config
+  ];
+
   buildInputs = [
     unixODBC
   ];
