From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyhon3Packages.deal: fix build by disabling test
Date: Tue, 17 Jan 2023 18:31:00 +0000
Message-ID: <211262.patch.29ef9cd1ca29@nixpkgs.nixlore.dev>
In-Reply-To: <211262@nixpkgs.nixlore.dev>
References: <211262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211262/commits/29ef9cd1ca2947be5c45cf0c8e9a452e61ee7d9b
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable 'test_exception_hook'.
Since commit 6d9c72445899838d00828e85b2c5057b99ccc8b0
(pytest 7.1.3 -> 7.2.0) the test fails.
Official CI builds with pytest 7.1.2. There doesn't seem to
be a way to submit an upstream issue.

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/deal/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/deal/default.nix b/pkgs/development/python-modules/deal/default.nix
index a7465d57dccb..3a91e8afeb6d 100644
--- a/pkgs/development/python-modules/deal/default.nix
+++ b/pkgs/development/python-modules/deal/default.nix
@@ -77,6 +77,8 @@ buildPythonPackage rec {
     "test_scheme_contract_is_satisfied_when_setting_arg"
     "test_scheme_contract_is_satisfied_within_chain"
     "test_scheme_errors_rewrite_message"
+    # broken since pytest > 7.1.3
+    "test_exception_hook"
   ];
 
   disabledTestPaths = [
