From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/25] pykeepass: mark broken if cross
Date: Fri, 05 May 2023 19:10:33 +0000
Message-ID: <230171.patch.40c552b233ed@nixpkgs.nixlore.dev>
In-Reply-To: <230171@nixpkgs.nixlore.dev>
References: <230171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230171/commits/40c552b233ed4161f0ee7046a2608ddd990a4a7a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykeepass/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pykeepass/default.nix b/pkgs/development/python-modules/pykeepass/default.nix
index da5f2826e434..16fc05d7bbd1 100644
--- a/pkgs/development/python-modules/pykeepass/default.nix
+++ b/pkgs/development/python-modules/pykeepass/default.nix
@@ -1,4 +1,6 @@
-{ lib, fetchFromGitHub, buildPythonPackage
+{ lib
+, stdenv
+, fetchFromGitHub, buildPythonPackage
 , lxml, pycryptodomex, construct
 , argon2-cffi, python-dateutil, future
 , python
@@ -40,5 +42,6 @@ buildPythonPackage rec {
     description = "Python library to interact with keepass databases (supports KDBX3 and KDBX4)";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ dotlambda ];
+    broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
   };
 }
