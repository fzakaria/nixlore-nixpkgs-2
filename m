From: "dariof4" <dazedtank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lisp-modules.prompter: init at 0.1.0
Date: Wed, 31 May 2023 00:28:47 +0000
Message-ID: <235095.patch.e59c30b59d83@nixpkgs.nixlore.dev>
In-Reply-To: <235095@nixpkgs.nixlore.dev>
References: <235095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235095/commits/e59c30b59d83ad22dbbc99372f155d18347a12a5
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Promter was an internal part of nyxt that was split off as it's own
external library in nyxt 3.0.0.
---
 pkgs/development/lisp-modules/packages.nix | 26 ++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 93e5e7484c1a..d49ba12ed91b 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -296,6 +296,32 @@ let
     };
   };
 
+  prompter = build-asdf-system {
+    pname = "prompter";
+    version = "0.1.0";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "atlas-engineer";
+      repo = "prompter";
+      rev = "0.1.0";
+      sha256 = "sha256-Duv7L2lMjr3VXsoujQDOMNHCbdUDX4RWoncVm9LDCZE=";
+    };
+
+    lispLibs = [
+      self.cl-containers
+      self.nclasses_0_5_0
+      super.alexandria
+      super.calispel
+      super.closer-mop
+      super.lparallel
+      super.moptilities
+      super.serapeum
+      super.str
+      super.trivial-package-local-nicknames
+    ];
+
+  };
+
   nasdf-unstable = build-asdf-system {
     inherit (super.nasdf) pname systems;
     version = "20230524-git";
