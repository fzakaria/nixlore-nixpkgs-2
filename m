From: "Matt Rixman" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pre-commit: prevent propagating inputs
Date: Wed, 31 May 2023 04:26:24 +0000
Message-ID: <235123.patch.617191c99401@nixpkgs.nixlore.dev>
In-Reply-To: <235123@nixpkgs.nixlore.dev>
References: <235123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235123/commits/617191c9940175368de5e156ce27ad46be3e1ff6
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a bug where pre-commit would pollute the PYTHONPATH with its
dependencies, potentially interfering with the user's dependencies.
---
 pkgs/tools/misc/pre-commit/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
index fac2d23fa729..a49c265df8af 100644
--- a/pkgs/tools/misc/pre-commit/default.nix
+++ b/pkgs/tools/misc/pre-commit/default.nix
@@ -101,6 +101,12 @@ buildPythonApplication rec {
     deactivate
   '';
 
+  # Propagating dependencies leaks them through $PYTHONPATH which causes issues
+  # when used in nix-shell.
+  postFixup = ''
+    rm $out/nix-support/propagated-build-inputs
+  '';
+
   disabledTests = [
     # ERROR: The install method you used for conda--probably either `pip install conda`
     # or `easy_install conda`--is not compatible with using conda as an application.
