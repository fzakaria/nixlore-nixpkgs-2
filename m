From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.croniter: fix build
Date: Sun, 14 Jun 2020 14:54:30 +0000
Message-ID: <90357.patch.f615621d7b0a@nixpkgs.nixlore.dev>
In-Reply-To: <90357@nixpkgs.nixlore.dev>
References: <90357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90357/commits/f615621d7b0a2914747c34e554d3abc913597bb6
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has new dependencies after update:
https://github.com/taichino/croniter/blob/master/requirements/base.txt
https://github.com/taichino/croniter/blob/master/requirements/test.txt
---
 pkgs/development/python-modules/croniter/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/croniter/default.nix b/pkgs/development/python-modules/croniter/default.nix
index 15aaf97d15c0..64b21c96b8b0 100644
--- a/pkgs/development/python-modules/croniter/default.nix
+++ b/pkgs/development/python-modules/croniter/default.nix
@@ -1,9 +1,11 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, natsort
 , python-dateutil
 , pytest
 , pytz
+, tzlocal
 }:
 
 buildPythonPackage rec {
@@ -16,12 +18,14 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
+    natsort
     python-dateutil
   ];
 
   checkInputs = [
     pytest
     pytz
+    tzlocal
   ];
 
   checkPhase = ''
