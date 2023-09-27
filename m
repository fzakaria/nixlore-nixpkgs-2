From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3Packages.httmock: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:05:04 +0000
Message-ID: <257527.patch.35f19436ff5e@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/35f19436ff5edc8f504bd99eeb7c9252528088ed
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httmock/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/httmock/default.nix b/pkgs/development/python-modules/httmock/default.nix
index f48cdbd1ff45..bf68f0d51f0a 100644
--- a/pkgs/development/python-modules/httmock/default.nix
+++ b/pkgs/development/python-modules/httmock/default.nix
@@ -16,8 +16,11 @@ buildPythonPackage rec {
     hash = "sha256-yid4vh1do0zqVzd1VV7gc+Du4VPrkeGFsDHqNbHL28I=";
   };
 
-  nativeCheckInputs = [
+  propagatedBuildInputs = [
     requests
+  ];
+
+  nativeCheckInputs = [
     pytestCheckHook
   ];
 
