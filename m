From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python3Packages.certomancer: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:25 +0000
Message-ID: <257527.patch.d6234c0360e1@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/d6234c0360e17b6ae54e514857b4a06c70da65fe
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/certomancer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/certomancer/default.nix b/pkgs/development/python-modules/certomancer/default.nix
index 641941e7f38d..e37628080209 100644
--- a/pkgs/development/python-modules/certomancer/default.nix
+++ b/pkgs/development/python-modules/certomancer/default.nix
@@ -54,6 +54,7 @@ buildPythonPackage rec {
     python-dateutil
     pyyaml
     tzlocal
+    cryptography # not actually optional, required for import of "certomancer"
   ];
 
   passthru.optional-dependencies = {
