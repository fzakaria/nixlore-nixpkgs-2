From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.prompt-toolkit: Add note to failing test
Date: Thu, 28 Jul 2022 14:11:54 +0000
Message-ID: <183337.patch.575faa2482c8@nixpkgs.nixlore.dev>
In-Reply-To: <183337@nixpkgs.nixlore.dev>
References: <183337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183337/commits/575faa2482c8dd6c6422be3f186d8ff0f89de1d1
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prompt-toolkit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/prompt-toolkit/default.nix b/pkgs/development/python-modules/prompt-toolkit/default.nix
index 02b188d2fdaa..16857a9be7ca 100644
--- a/pkgs/development/python-modules/prompt-toolkit/default.nix
+++ b/pkgs/development/python-modules/prompt-toolkit/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  # tests/test_completion.py:206: AssertionError
+  # https://github.com/prompt-toolkit/python-prompt-toolkit/issues/1657
   disabledTests = [
     "test_pathcompleter_can_expanduser"
   ];
