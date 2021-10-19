From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.afdko: update tests for ufonormalizer-0.6.1
Date: Tue, 19 Oct 2021 15:52:42 +0000
Message-ID: <142230.patch.016b0a423aea@nixpkgs.nixlore.dev>
In-Reply-To: <142230@nixpkgs.nixlore.dev>
References: <142230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142230/commits/016b0a423aea9a789d1327dff3fd10b908bd1e91
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream confirmed test failure is benign and needs to update test
output by removing files. Let's unbreak staging-next my removing files.

Closes: https://github.com/NixOS/nixpkgs/issues/141423
---
 pkgs/development/python-modules/afdko/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index 9a4dbbab3745..802da2c68562 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -58,7 +58,13 @@ buildPythonPackage rec {
   # https://github.com/adobe-type-tools/afdko/issues/1216
   doCheck = stdenv.isx86_64;
   checkInputs = [ pytestCheckHook ];
-  preCheck = "export PATH=$PATH:$out/bin";
+  preCheck = ''
+    export PATH=$PATH:$out/bin
+
+    # Update tests to match ufinormalizer-0.6.1 expectations:
+    #   https://github.com/adobe-type-tools/afdko/issues/1418
+    find tests -name layerinfo.plist -delete
+  '';
   disabledTests = [
     # Disable slow tests, reduces test time ~25 %
     "test_report"
