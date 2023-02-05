From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.fastapi: mark broken for python 3.11
Date: Sun, 05 Feb 2023 15:06:26 +0000
Message-ID: <214766.patch.d111204f1427@nixpkgs.nixlore.dev>
In-Reply-To: <214766@nixpkgs.nixlore.dev>
References: <214766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214766/commits/d111204f14275b30ccb8e75481ace8ec071dd96e
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastapi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index 37671597fc84..cc52adc5550e 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -17,6 +17,7 @@
 , sqlalchemy
 , trio
 , pythonOlder
+, pythonAtLeast
 }:
 
 buildPythonPackage rec {
@@ -97,5 +98,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/tiangolo/fastapi";
     license = licenses.mit;
     maintainers = with maintainers; [ wd15 ];
+    # methodobject.h:59: PyCFunction_GET_FLAGS: Assertion `PyCFunction_Check(func)' failed
+    broken = pythonAtLeast "3.11"; # At 2023-02-05
   };
 }
