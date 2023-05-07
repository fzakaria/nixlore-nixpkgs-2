From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/45] python3Packages.sqlparse: apply patch for CVE-2023-30608
Date: Sun, 07 May 2023 05:48:11 +0000
Message-ID: <230451.patch.946b9ebcb753@nixpkgs.nixlore.dev>
In-Reply-To: <230451@nixpkgs.nixlore.dev>
References: <230451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230451/commits/946b9ebcb753e73e1c76d76cdb5618cc2d9d4070
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/advisories/GHSA-rrm6-wvj7-cwh2
---
 .../sqlparse/CVE-2023-30608.patch             | 48 +++++++++++++++++++
 .../python-modules/sqlparse/default.nix       |  4 ++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlparse/CVE-2023-30608.patch

diff --git a/pkgs/development/python-modules/sqlparse/CVE-2023-30608.patch b/pkgs/development/python-modules/sqlparse/CVE-2023-30608.patch
new file mode 100644
index 000000000000..eeb6541b6fcd
--- /dev/null
+++ b/pkgs/development/python-modules/sqlparse/CVE-2023-30608.patch
@@ -0,0 +1,48 @@
+From 7e85934218a8251e856a3f47021f5e3c7f03808c Mon Sep 17 00:00:00 2001
+From: Andi Albrecht <albrecht.andi@gmail.com>
+Date: Mon, 20 Mar 2023 08:33:46 +0100
+Subject: [PATCH] Remove unnecessary parts in regex for bad escaping.
+
+The regex tried to deal with situations where escaping in the
+SQL to be parsed was suspicious.
+
+(cherry picked from commit c457abd5f097dd13fb21543381e7cfafe7d31cfb)
+---
+ sqlparse/keywords.py | 4 ++--
+ tests/test_split.py  | 4 ++--
+ 2 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/sqlparse/keywords.py b/sqlparse/keywords.py
+index 6850628..4e97477 100644
+--- a/sqlparse/keywords.py
++++ b/sqlparse/keywords.py
+@@ -66,9 +66,9 @@ SQL_REGEX = {
+         (r'(?![_A-ZÀ-Ü])-?(\d+(\.\d*)|\.\d+)(?![_A-ZÀ-Ü])',
+          tokens.Number.Float),
+         (r'(?![_A-ZÀ-Ü])-?\d+(?![_A-ZÀ-Ü])', tokens.Number.Integer),
+-        (r"'(''|\\\\|\\'|[^'])*'", tokens.String.Single),
++        (r"'(''|\\'|[^'])*'", tokens.String.Single),
+         # not a real string literal in ANSI SQL:
+-        (r'"(""|\\\\|\\"|[^"])*"', tokens.String.Symbol),
++        (r'"(""|\\"|[^"])*"', tokens.String.Symbol),
+         (r'(""|".*?[^\\]")', tokens.String.Symbol),
+         # sqlite names can be escaped with [square brackets]. left bracket
+         # cannot be preceded by word character or a right bracket --
+diff --git a/tests/test_split.py b/tests/test_split.py
+index a9d7576..e79750e 100644
+--- a/tests/test_split.py
++++ b/tests/test_split.py
+@@ -18,8 +18,8 @@ def test_split_semicolon():
+ 
+ 
+ def test_split_backslash():
+-    stmts = sqlparse.parse(r"select '\\'; select '\''; select '\\\'';")
+-    assert len(stmts) == 3
++    stmts = sqlparse.parse("select '\'; select '\'';")
++    assert len(stmts) == 2
+ 
+ 
+ @pytest.mark.parametrize('fn', ['function.sql',
+-- 
+2.40.1
+
diff --git a/pkgs/development/python-modules/sqlparse/default.nix b/pkgs/development/python-modules/sqlparse/default.nix
index 29e92cdecb93..7070eb0138f3 100644
--- a/pkgs/development/python-modules/sqlparse/default.nix
+++ b/pkgs/development/python-modules/sqlparse/default.nix
@@ -17,6 +17,10 @@ buildPythonPackage rec {
     sha256 = "0c00730c74263a94e5a9919ade150dfc3b19c574389985446148402998287dae";
   };
 
+  patches = [
+    ./CVE-2023-30608.patch
+  ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   checkInputs = [ pytestCheckHook ];
