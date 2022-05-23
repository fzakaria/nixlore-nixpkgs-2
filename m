From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyzbar: mark package broken for darwin
Date: Mon, 23 May 2022 08:39:34 +0000
Message-ID: <174086.patch.dd67717d7806@nixpkgs.nixlore.dev>
In-Reply-To: <174086@nixpkgs.nixlore.dev>
References: <174086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174086/commits/dd67717d780677aea6f4359e3cbfcf464f51ffd1
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/pyzbar/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyzbar/default.nix b/pkgs/development/python-modules/pyzbar/default.nix
index 4ba523f6b21a..a60fe8a622f2 100644
--- a/pkgs/development/python-modules/pyzbar/default.nix
+++ b/pkgs/development/python-modules/pyzbar/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchFromGitHub, numpy, pillow, zbar, pytestCheckHook }:
+{ lib, buildPythonPackage, fetchFromGitHub, numpy, pillow, zbar, pytestCheckHook, stdenv }:
 
 buildPythonPackage rec {
   pname = "pyzbar";
@@ -36,5 +36,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/NaturalHistoryMuseum/pyzbar";
     license = licenses.mit;
     maintainers = with maintainers; [ gador ];
+    # zbar-0.23.90-lib/lib/libzbar.so.0, 6): image not found
+    broken = stdenv.isDarwin;
   };
 }
