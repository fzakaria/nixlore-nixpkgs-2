From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flit: disable tests for PEP 668
Date: Mon, 08 May 2023 15:22:12 +0000
Message-ID: <230706.patch.a43e1757b806@nixpkgs.nixlore.dev>
In-Reply-To: <230706@nixpkgs.nixlore.dev>
References: <230706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230706/commits/a43e1757b806137d0fef66d8f968261aab87274f
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install tests call `pip` directly, and that doesn't work with PEP
668 anymore.

See #229166
---
 pkgs/development/python-modules/flit/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/flit/default.nix b/pkgs/development/python-modules/flit/default.nix
index b28f4f6d5a61..58e10e22a47c 100644
--- a/pkgs/development/python-modules/flit/default.nix
+++ b/pkgs/development/python-modules/flit/default.nix
@@ -43,6 +43,11 @@ buildPythonPackage rec {
   disabledTests = [
     # needs some ini file.
     "test_invalid_classifier"
+    # calls pip directly. disabled for PEP 668
+    "test_install_data_dir"
+    "test_install_module_pep621"
+    "test_symlink_data_dir"
+    "test_symlink_module_pep621"
   ];
 
   meta = with lib; {
