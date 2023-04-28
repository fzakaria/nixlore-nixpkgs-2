From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.dj-database-url: add pythonImportsCheck
Date: Fri, 28 Apr 2023 04:40:06 +0000
Message-ID: <228643.patch.c63ff3f64bfd@nixpkgs.nixlore.dev>
In-Reply-To: <228643@nixpkgs.nixlore.dev>
References: <228643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228643/commits/c63ff3f64bfdd7ec0d480a76f2fe7b72798d65dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dj-database-url/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dj-database-url/default.nix b/pkgs/development/python-modules/dj-database-url/default.nix
index 5c70d43df439..2c0b399e3c52 100644
--- a/pkgs/development/python-modules/dj-database-url/default.nix
+++ b/pkgs/development/python-modules/dj-database-url/default.nix
@@ -24,6 +24,10 @@ buildPythonPackage rec {
   # Tests access a DB via network
   doCheck = false;
 
+  pythonImportsCheck = [
+    "dj_database_url"
+  ];
+
   meta = with lib; {
     description = "Use Database URLs in your Django Application";
     homepage = "https://github.com/jazzband/dj-database-url";
