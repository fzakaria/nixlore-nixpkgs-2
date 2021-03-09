From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@affinitic.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible-lint: fix failing test on deprecation warning
Date: Tue, 09 Mar 2021 22:48:39 +0000
Message-ID: <115637.patch.7748cecd8726@nixpkgs.nixlore.dev>
In-Reply-To: <115637@nixpkgs.nixlore.dev>
References: <115637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115637/commits/7748cecd8726bb122da03ffa9937b99c78cfd928
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignore the deprecation warning during test. The deprecation warning is
due to a recent version of pyyaml which [moved some of their packages](https://github.com/yaml/pyyaml/commit/89f608599d700bf2976bf9307f9f86565f27a80e)

This fixes #113807
---
 pkgs/development/python-modules/ansible-lint/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
index 2718ba7670b5..23899d49010a 100644
--- a/pkgs/development/python-modules/ansible-lint/default.nix
+++ b/pkgs/development/python-modules/ansible-lint/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   '';
 
   checkPhase = ''
-    pytest -k 'not test_run_playbook_github and not test_run_single_role_path_no_trailing_slash_script'
+    pytest -W ignore::DeprecationWarning -k 'not test_run_playbook_github and not test_run_single_role_path_no_trailing_slash_script'
   '';
 
   meta = with lib; {
