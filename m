From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.memory-allocator: add pythonImportsCheck
Date: Fri, 16 Jul 2021 20:43:16 +0000
Message-ID: <130396.patch.1a5be74ddddc@nixpkgs.nixlore.dev>
In-Reply-To: <130396@nixpkgs.nixlore.dev>
References: <130396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130396/commits/1a5be74ddddcbef25314f3162ab00c7c4ff7116d
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/memory-allocator/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/memory-allocator/default.nix b/pkgs/development/python-modules/memory-allocator/default.nix
index dba1d5677d37..cbb521ea985a 100644
--- a/pkgs/development/python-modules/memory-allocator/default.nix
+++ b/pkgs/development/python-modules/memory-allocator/default.nix
@@ -14,9 +14,9 @@ buildPythonPackage rec {
     sha256 = "sha256-UUcR71e3eAQIQpmWM+AVQxVtgHvrNjaIlHo5pURUln0=";
   };
 
-  propagatedBuildInputs = [
-    cython
-  ];
+  propagatedBuildInputs = [ cython ];
+
+  pythonImportsCheck = [ "memory_allocator" ];
 
   meta = with lib; {
     description = "An extension class to allocate memory easily with cython";
