From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/python: use callPackage from the python scope
Date: Tue, 21 Mar 2023 19:51:10 +0000
Message-ID: <222413.patch.7b141e148099@nixpkgs.nixlore.dev>
In-Reply-To: <222413@nixpkgs.nixlore.dev>
References: <222413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222413/commits/7b141e1480990303a34fbda41b22565aef2fc34b
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is simpler and allows for multiple attrs from the python scope

remove unnecessary obvious note
---
 doc/languages-frameworks/python.section.md | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index a65cea533bc0..f7a429160d1b 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -877,27 +877,18 @@ buildPythonPackage rec {
 }
 ```
 
-It takes an argument `buildPythonPackage`. We now call this function using
-`callPackage` in the definition of our environment
+It takes an argument `buildPythonPackage`. We now call this function using the
+`callPackage` from the `python38Packages` scope in the definition of our environment
 
 ```nix
 with import <nixpkgs> {};
 
 ( let
-    toolz = callPackage /path/to/toolz/release.nix {
-      buildPythonPackage = python38Packages.buildPythonPackage;
-    };
+    toolz = python38Packages.callPackage /path/to/toolz/release.nix { };
   in python38.withPackages (ps: [ ps.numpy toolz ])
 ).env
 ```
 
-Important to remember is that the Python version for which the package is made
-depends on the `python` derivation that is passed to `buildPythonPackage`. Nix
-tries to automatically pass arguments when possible, which is why generally you
-don't explicitly define which `python` derivation should be used. In the above
-example we use `buildPythonPackage` that is part of the set `python38Packages`,
-and in this case the `python38` interpreter is automatically used.
-
 ## Reference {#reference}
 
 ### Interpreters {#interpreters}
