From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-lint: disable tests on darwin
Date: Mon, 26 Apr 2021 16:35:02 +0000
Message-ID: <120758.patch.0e3b57f6f56a@nixpkgs.nixlore.dev>
In-Reply-To: <120758@nixpkgs.nixlore.dev>
References: <120758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120758/commits/0e3b57f6f56afa029cfe08b789e67bc27ac0887d
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-lint/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
index e404edddbcf3..8388cd33e084 100644
--- a/pkgs/development/python-modules/ansible-lint/default.nix
+++ b/pkgs/development/python-modules/ansible-lint/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , fetchPypi
 , buildPythonPackage
 , isPy27
@@ -63,6 +64,9 @@ buildPythonPackage rec {
     "test_role_handler_positive"
   ];
 
+  # fails to run tests due to issues with temporary directory
+  doCheck = !stdenv.isDarwin;
+
   makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ansible ]}" ];
 
   meta = with lib; {
