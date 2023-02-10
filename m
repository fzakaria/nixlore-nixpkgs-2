From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pre-commit: fix build on aarch64-linux
Date: Fri, 10 Feb 2023 08:52:53 +0000
Message-ID: <215656.patch.cb88681631e5@nixpkgs.nixlore.dev>
In-Reply-To: <215656@nixpkgs.nixlore.dev>
References: <215656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215656/commits/cb88681631e57de52828dfccc8e9092801b70f62
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pre-commit/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
index 593ff2c68bd0..f51fcf254f98 100644
--- a/pkgs/tools/misc/pre-commit/default.nix
+++ b/pkgs/tools/misc/pre-commit/default.nix
@@ -159,6 +159,9 @@ buildPythonPackage rec {
     "test_sub_staged"
     "test_submodule_does_not_discard_changes"
     "test_submodule_does_not_discard_changes_recurse"
+  ] ++ lib.optionals (stdenv.isLinux && stdenv.isAarch64) [
+    # requires gcc bump
+    "test_rust_hook"
   ];
 
   pythonImportsCheck = [
