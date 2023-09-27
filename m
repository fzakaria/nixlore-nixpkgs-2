From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python3Packages.pytest-asyncio: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:05:44 +0000
Message-ID: <257527.patch.868eb7416adc@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/868eb7416adcd2c72fed79d06d6ffb1d5e052fff
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-asyncio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-asyncio/default.nix b/pkgs/development/python-modules/pytest-asyncio/default.nix
index 96179595a9ae..d2a359e4fee6 100644
--- a/pkgs/development/python-modules/pytest-asyncio/default.nix
+++ b/pkgs/development/python-modules/pytest-asyncio/default.nix
@@ -47,7 +47,7 @@ buildPythonPackage rec {
   doCheck = false;
   passthru.tests.pytest = callPackage ./tests.nix {};
 
-  pythonImportsCheck = [
+  pythonImportsExtrasCheck = [
     "pytest_asyncio"
   ];
 
