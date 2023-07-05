From: "Matt Rixman" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pre-commit: fixing import bug for built-in hooks
Date: Wed, 05 Jul 2023 14:07:56 +0000
Message-ID: <241698.patch.93c163ffda1f@nixpkgs.nixlore.dev>
In-Reply-To: <241698@nixpkgs.nixlore.dev>
References: <241698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241698/commits/93c163ffda1fb938792a69886343316b728dda82
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a previous change, I prevented PYTHONPATH from propatating into nix
devshells.  This fixed some problems where pre-commit's dependenceis
were being used instead of the user's dependencies.

But pre-commit bundles three pre-commit hooks internally (as opposed to
"normal" hooks, which are references to external repo's).  By removing
PYTHONPATH, I prevented these internal hooks from being correctly
imported.

This change adds PYTHONPATH to the wrapper which launches pre-commit so
that those built-in hooks can be called directly.
---
 pkgs/tools/misc/pre-commit/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
index ded7b3290d3c..4d424c8734f0 100644
--- a/pkgs/tools/misc/pre-commit/default.nix
+++ b/pkgs/tools/misc/pre-commit/default.nix
@@ -101,12 +101,18 @@ buildPythonApplication rec {
     deactivate
   '';
 
-  # Propagating dependencies leaks them through $PYTHONPATH which causes issues
-  # when used in nix-shell.
+
+  # Propagating inputs causes them to show up in $PYTHONPATH in a nix shell,
+  # this is problematic because they might conflict with the user's dependencies,
+  # so we remove them...
   postFixup = ''
     rm $out/nix-support/propagated-build-inputs
   '';
 
+  # ...but now we've hidden parts of pre-commit from itself (e.g. the built-in hooks)
+  # so we restore PYTHONPATH, but only inside of the wrapper.
+  makeWrapperArgs = ''--set PYTHONPATH $PYTHONPATH'';
+
   disabledTests = [
     # ERROR: The install method you used for conda--probably either `pip install conda`
     # or `easy_install conda`--is not compatible with using conda as an application.
