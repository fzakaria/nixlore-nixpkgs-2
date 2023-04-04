From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <k@galkowski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbclPackages._40ants-doc-test: fix build
Date: Tue, 04 Apr 2023 10:31:26 +0000
Message-ID: <224627.patch.0f7a458eb617@nixpkgs.nixlore.dev>
In-Reply-To: <224627@nixpkgs.nixlore.dev>
References: <224627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224627/commits/0f7a458eb6174828283ae89e2232b5862ae5de9a
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 2fc10bbc35a6..deaa073c89cb 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -550,6 +550,24 @@ let
     ];
   };
 
+  _40ants-doc-test = super._40ants-doc-test.overrideLispAttrs (o: {
+    lispLibs = o.lispLibs ++ (with self; [
+      swank
+      slynk
+      spinneret
+      cl-fad
+      dexador
+      log4cl
+      tmpdir
+      trivial-extract
+      lass
+      xml-emitter
+      stem
+      jonathan
+      docs-config
+    ]);
+  });
+
   });
 
 in packages
