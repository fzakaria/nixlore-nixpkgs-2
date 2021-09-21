From: "Andrea Scarpino" <andrea@scarpino.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] Fix dependency
Date: Tue, 21 Sep 2021 22:41:45 +0000
Message-ID: <138849.patch.d593b41c55f4@nixpkgs.nixlore.dev>
In-Reply-To: <138849@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849/commits/d593b41c55f4bd2070c92ffa64eabaf4d1de2169
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-compat/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
index 4a1448522d76..d76c228ea83c 100644
--- a/pkgs/development/python-modules/ansible-compat/default.nix
+++ b/pkgs/development/python-modules/ansible-compat/default.nix
@@ -24,13 +24,13 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     pyyaml
+    packaging
   ];
 
   checkInputs = [
     pytestCheckHook
     pytest-mock
     flaky
-    packaging
   ];
 
   meta = with lib; {
@@ -40,4 +40,3 @@ buildPythonPackage rec {
     maintainers = with maintainers; [ ilpianista ];
   };
 }
-
