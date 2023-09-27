From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.canals: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:24 +0000
Message-ID: <257527.patch.beff1e1471d1@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/beff1e1471d1606e33bcf40b768d4c09a1515dd6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/canals/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/canals/default.nix b/pkgs/development/python-modules/canals/default.nix
index b74594f25ed9..6c87d3aa2f37 100644
--- a/pkgs/development/python-modules/canals/default.nix
+++ b/pkgs/development/python-modules/canals/default.nix
@@ -32,6 +32,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     networkx
+    requests # not actually optional as advertised, required to import "canals"
   ];
 
   passthru.optional-dependencies = {
