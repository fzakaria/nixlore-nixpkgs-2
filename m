From: "Luke Gorrie" <luke@nuddy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lisp-modules.mcclim-layouts: fix build
Date: Fri, 14 Apr 2023 12:58:04 +0000
Message-ID: <226149.patch.f6b48239e432@nixpkgs.nixlore.dev>
In-Reply-To: <226149@nixpkgs.nixlore.dev>
References: <226149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226149/commits/f6b48239e43284fb39941897db633abcc2d80d52
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/ql.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 0517a527cc38..71043571275d 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -218,6 +218,12 @@ let
         self.mcclim-fonts
       ];
     });
+    mcclim-layouts = super.mcclim-layouts.overrideLispAttrs (o: {
+      systems = [ "mcclim-layouts" "mcclim-layouts/tab" ];
+      lispLibs = o.lispLibs ++ [
+        self.mcclim
+      ];
+});
   });
 
   qlpkgs =
