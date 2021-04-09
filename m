From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pango: devdoc target is not reproducible
Date: Fri, 09 Apr 2021 15:20:56 +0000
Message-ID: <118910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118910
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Building the `devdoc` output of `pango` does not produce the exact same output each time it is build.

Having bit-by-bit reproducible derivations makes auditing build processes easier. This package is especially interesting since it is part of the milestone tracked by https://r13y.com

**To Reproduce**
Steps to reproduce the behavior:

`nix-build "<nixpkgs>" -A pango.devdoc --check`

**Expected behavior**

Success!

**Additional context**

There is an upstream patch to gi-docgen at https://gitlab.gnome.org/GNOME/gi-docgen/-/merge_requests/53/diffs.patch that might help, but doesn't seem to completely fix the issue yet. Starting point:
```
diff --git a/pkgs/development/tools/documentation/gi-docgen/default.nix b/pkgs/development/tools/documentation/gi-docgen/default.nix
index 72b5364eb45..57dbe62a667 100644
--- a/pkgs/development/tools/documentation/gi-docgen/default.nix
+++ b/pkgs/development/tools/documentation/gi-docgen/default.nix
@@ -61,6 +61,11 @@ python3.pkgs.buildPythonApplication rec {
       url = "https://gitlab.gnome.org/jtojnar/gi-docgen/commit/08dcc31f62be1a5af9bd9f8f702f321f4b5cffde.patch";
       sha256 = "vAT8s7zQ9zCoZWK+6PsxcD5/48ZAfIOl4RSNljRCGWQ=";
     })
+    # make DevHelp sections & index.json have stable ordering
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gi-docgen/-/merge_requests/53/diffs.patch";
+      sha256 = "sha256-nG0Dt///w7agXAvWNtGdBQSaKMXNHraGO1svmn9FynI=";
+    })
   ];
 
   nativeBuildInputs = [
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118910
