From: "Wim de With" <wf@dewith.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ansible-lint: Unset PYTHONPATH in wrapper
Date: Mon, 28 Aug 2023 10:37:47 +0000
Message-ID: <251948.patch.7ee368a9a7c8@nixpkgs.nixlore.dev>
In-Reply-To: <251948@nixpkgs.nixlore.dev>
References: <251948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251948/commits/7ee368a9a7c8cb999242802bbb65cee837964de4
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a weird interaction between PYTHONPATH and the
explicitly set Python search paths with site.addsitedir. Since
ruamel.yaml updated to 0.17.32, ansible-lint errors with the following
error: ModuleNotFoundError: No module named 'ruamel.yaml'

By unsetting the PYTHONPATH, this mitigates the issue, though a more
thorough fix is still needed.
---
 pkgs/tools/admin/ansible/lint.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/ansible/lint.nix b/pkgs/tools/admin/ansible/lint.nix
index f62b3f4b39410..0fd25033a7565 100644
--- a/pkgs/tools/admin/ansible/lint.nix
+++ b/pkgs/tools/admin/ansible/lint.nix
@@ -79,7 +79,10 @@ python3.pkgs.buildPythonApplication rec {
     "test_discover_lintables_umlaut"
   ];
 
-  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ansible ]}" ];
+  makeWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath [ ansible ]}"
+    "--unset PYTHONPATH"
+  ];
 
   meta = with lib; {
     description = "Best practices checker for Ansible";
