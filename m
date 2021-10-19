From: "Luke Gorrie" <luke@nuddy.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] lisp-modules: Override esrap with patches for SBCL 2.1.9 compat
Date: Tue, 19 Oct 2021 13:05:28 +0000
Message-ID: <142209.patch.5b6644f602e8@nixpkgs.nixlore.dev>
In-Reply-To: <142209@nixpkgs.nixlore.dev>
References: <142209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142209/commits/5b6644f602e8f08652a8e2e736080dde35be2c48
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lisp-modules/quicklisp-to-nix-overrides.nix    | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix
index b68a2b2c2fb7..157cf8302c82 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix
@@ -292,5 +292,19 @@ $out/lib/common-lisp/query-fs"
     };
   };
   lla = addNativeLibs [ pkgs.openblas ];
+  esrap = x: {
+    overrides = y: (x.overrides y) // {
+      postPatch = ''
+        patch -p1 < ${
+          # Quicklisp 2021-08-07 packages an Esrap that doesn't build with SBCL 2.1.9.
+          # Therefore we pull patches from the Esrap repo to fix this.
+          # See https://github.com/scymtym/parser.common-rules/issues/1
+          pkgs.fetchurl {
+            url = https://github.com/scymtym/esrap/compare/4034df872c2b1b8e91adbccab491645c8138253b...c99c33a33ff58ca85e8ba73912eba45d458eaa72.diff;
+            sha256 = "sha256:1sg2mgzilmwj5kwlmx0s60wk2769c3mpqjl00ga2p74ra5hykvx8";
+          }}
+      '';
+    };
+  };
 #  cl-opengl = addNativeLibs [ pkgs.libGL pkgs.glfw ];
 }
