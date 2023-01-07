From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] poetry: don't propagate dependencies
Date: Sat, 07 Jan 2023 18:41:31 +0000
Message-ID: <209534.patch.702089391815@nixpkgs.nixlore.dev>
In-Reply-To: <209534@nixpkgs.nixlore.dev>
References: <209534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209534/commits/7020893918157a0c67ce3b61967afc3a5205b13e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was also done for poetry as packaged using poetry2nix.
---
 pkgs/tools/package-management/poetry/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
index decc872c0501..25c2521181ce 100644
--- a/pkgs/tools/package-management/poetry/default.nix
+++ b/pkgs/tools/package-management/poetry/default.nix
@@ -63,6 +63,12 @@ in python.pkgs.buildPythonApplication rec {
       --zsh <($out/bin/poetry completions zsh) \
   '';
 
+  # Propagating dependencies leaks them through $PYTHONPATH which causes issues
+  # when used in nix-shell.
+  postFixup = ''
+    rm $out/nix-support/propagated-build-inputs
+  '';
+
   checkInputs = with python.pkgs; [
     cachy
     deepdiff
