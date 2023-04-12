From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python310Packages.asgiref: Fix tests on darwin
Date: Wed, 12 Apr 2023 15:52:53 +0000
Message-ID: <225906.patch.d8b23285402b@nixpkgs.nixlore.dev>
In-Reply-To: <225906@nixpkgs.nixlore.dev>
References: <225906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225906/commits/d8b23285402be129214194af59086d4a24257cb5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a48dcc5da17e1507549770fdc525aa1bcbc1241e)
---
 pkgs/development/python-modules/asgiref/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/asgiref/default.nix b/pkgs/development/python-modules/asgiref/default.nix
index 4ccbe3175cc8..47b5ba923846 100644
--- a/pkgs/development/python-modules/asgiref/default.nix
+++ b/pkgs/development/python-modules/asgiref/default.nix
@@ -35,6 +35,8 @@ buildPythonPackage rec {
     "test_multiprocessing"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "asgiref" ];
 
   meta = with lib; {
