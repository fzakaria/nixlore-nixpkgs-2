From: =?utf-8?q?Manuel_B=C3=A4renz?= <m.baerenz@sonnen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.mysql-connector: Fix darwin build
Date: Fri, 10 Jun 2022 15:05:16 +0000
Message-ID: <177189.patch.19c10d9c38ed@nixpkgs.nixlore.dev>
In-Reply-To: <177189@nixpkgs.nixlore.dev>
References: <177189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177189/commits/19c10d9c38ed58e40917306e5fd67d01779f052f
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mysql-connector/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mysql-connector/default.nix b/pkgs/development/python-modules/mysql-connector/default.nix
index bfba22c8454a..2ce938479025 100644
--- a/pkgs/development/python-modules/mysql-connector/default.nix
+++ b/pkgs/development/python-modules/mysql-connector/default.nix
@@ -6,6 +6,7 @@
 , fetchFromGitHub
 , protobuf
 , pythonOlder
+, gcc
 }:
 
 buildPythonPackage rec {
@@ -43,8 +44,11 @@ buildPythonPackage rec {
   # Tests require a running MySQL instance
   doCheck = false;
 
+  nativeBuildInputs = lib.optionals stdenv.isDarwin [
+    gcc
+  ];
+
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "A MySQL driver";
     longDescription = ''
       A MySQL driver that does not depend on MySQL C client libraries and
