From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27.pkgs.joblib: Disable package
Date: Tue, 15 Sep 2020 13:13:27 +0000
Message-ID: <98046.patch.43d64b163d16@nixpkgs.nixlore.dev>
In-Reply-To: <98046@nixpkgs.nixlore.dev>
References: <98046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98046/commits/43d64b163d16bbfc2c500e16545c09514809edbd
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version 0.16.0 doesn't support Python older than 3.6.
---
 pkgs/development/python-modules/joblib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
index de60f1426708..fa4fc450f1a8 100644
--- a/pkgs/development/python-modules/joblib/default.nix
+++ b/pkgs/development/python-modules/joblib/default.nix
@@ -1,4 +1,5 @@
 { lib
+, pythonOlder
 , buildPythonPackage
 , fetchPypi
 , stdenv
@@ -13,6 +14,7 @@
 buildPythonPackage rec {
   pname = "joblib";
   version = "0.16.0";
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
