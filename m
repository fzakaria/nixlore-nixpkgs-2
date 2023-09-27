From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python3Packages.dvc-http: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:54 +0000
Message-ID: <257527.patch.1feac8fd4e59@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/1feac8fd4e598fcb7d2ed38d27a94fa2ac0e56cc
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvc-http/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dvc-http/default.nix b/pkgs/development/python-modules/dvc-http/default.nix
index cb812d850c16..24e70b570a16 100644
--- a/pkgs/development/python-modules/dvc-http/default.nix
+++ b/pkgs/development/python-modules/dvc-http/default.nix
@@ -2,6 +2,7 @@
 , aiohttp-retry
 , buildPythonPackage
 , fetchFromGitHub
+, packaging
 , dvc-objects
 , fsspec
 , pythonOlder
@@ -30,6 +31,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    packaging
     dvc-objects
     fsspec
     aiohttp-retry
