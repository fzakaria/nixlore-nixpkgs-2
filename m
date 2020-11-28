From: "Lucas Eduardo" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fix nesting of codeblocks into list items as suggested by @jtojnar
Date: Sat, 28 Nov 2020 18:02:47 +0000
Message-ID: <105270.patch.9be173fcd0d2@nixpkgs.nixlore.dev>
In-Reply-To: <105270@nixpkgs.nixlore.dev>
References: <105270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105270/commits/9be173fcd0d22d2c5b01cb3f5dc789e84c3072f9
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: GitHub <noreply@github.com>
---
 doc/languages-frameworks/texlive.section.md | 38 ++++++++++-----------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
index a5dc8fd8ce70..265590989860 100644
--- a/doc/languages-frameworks/texlive.section.md
+++ b/doc/languages-frameworks/texlive.section.md
@@ -8,32 +8,32 @@ Since release 15.09 there is a new TeX Live packaging that lives entirely under
 - For basic usage just pull `texlive.combined.scheme-basic` for an environment with basic LaTeX support.
 - It typically won't work to use separately installed packages together. Instead, you can build a custom set of packages like this:
 
-```nix
-texlive.combine {
-  inherit (texlive) scheme-small collection-langkorean algorithms cm-super;
-}
-```
+  ```nix
+  texlive.combine {
+    inherit (texlive) scheme-small collection-langkorean algorithms cm-super;
+  }
+  ```
 
 - There are all the schemes, collections and a few thousand packages, as defined upstream (perhaps with tiny differences).
 - By default you only get executables and files needed during runtime, and a little documentation for the core packages. To change that, you need to add `pkgFilter` function to `combine`.
 
-```nix
-texlive.combine {
-  # inherit (texlive) whatever-you-want;
-  pkgFilter = pkg:
-    pkg.tlType == "run" || pkg.tlType == "bin" || pkg.pname == "cm-super";
-  # elem tlType [ "run" "bin" "doc" "source" ]
-  # there are also other attributes: version, name
-}
-```
+  ```nix
+  texlive.combine {
+    # inherit (texlive) whatever-you-want;
+    pkgFilter = pkg:
+      pkg.tlType == "run" || pkg.tlType == "bin" || pkg.pname == "cm-super";
+    # elem tlType [ "run" "bin" "doc" "source" ]
+    # there are also other attributes: version, name
+  }
+  ```
 
 - You can list packages e.g. by `nix repl`.
 
-```ShellSession
-$ nix repl
-nix-repl> :l <nixpkgs>
-nix-repl> texlive.collection-[TAB]
-```
+  ```ShellSession
+  $ nix repl
+  nix-repl> :l <nixpkgs>
+  nix-repl> texlive.collection-[TAB]
+  ```
 
 - Note that the wrapper assumes that the result has a chance to be useful. For example, the core executables should be present, as well as some core data files. The supported way of ensuring this is by including some scheme, for example `scheme-basic`, into the combination.
 
