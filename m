From: "Luke Gorrie" <luke@nuddy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lispPackages_new.coalton: init at 2022-10-17
Date: Tue, 25 Oct 2022 08:47:36 +0000
Message-ID: <197694.patch.ff6c4f58b85a@nixpkgs.nixlore.dev>
In-Reply-To: <197694@nixpkgs.nixlore.dev>
References: <197694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197694/commits/ff6c4f58b85a430c2ead464f57681bb621ef08e1
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coalton is not included in Quicklisp and so for now we need to package
it manually.

This works in light testing at the REPL.
---
 pkgs/development/lisp-modules-new/packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/lisp-modules-new/packages.nix b/pkgs/development/lisp-modules-new/packages.nix
index 97c1cf0fca5b..7f1e17376654 100644
--- a/pkgs/development/lisp-modules-new/packages.nix
+++ b/pkgs/development/lisp-modules-new/packages.nix
@@ -332,6 +332,21 @@ let
     version = "f19162e76";
   });
 
+  coalton = build-asdf-system {
+    pname = "coalton";
+    version = "2022-10-17";
+    src = pkgs.fetchFromGitHub {
+      owner = "coalton-lang";
+      repo = "coalton";
+      rev = "d91d11d95d70a38d199bf1b4e68ff342f1815d94";
+      sha256 = "sha256-2kAxoAVu0lWealRc9sKTNjzi+7/ovazcefnwVnw8WkY=";
+    };
+    lispLibs = with ql; [ alexandria trivia fset float-features split-sequence uiop
+                          trivial-garbage fiasco yason trivial-benchmark
+                          html-entities ];
+
+  };
+
   };
 
 in packages
