From: "Luke Gorrie" <luke@nuddy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lisp-modules.kons-9: init from trunk
Date: Thu, 27 Apr 2023 06:52:09 +0000
Message-ID: <228464.patch.ae269eca3a6e@nixpkgs.nixlore.dev>
In-Reply-To: <228464@nixpkgs.nixlore.dev>
References: <228464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228464/commits/ae269eca3a6e0203ae3480c4d73fb19392a4fc88
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index fdb4e0995aee..a2f8a20d3c01 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -591,6 +591,23 @@ let
     lispLibs = with super; [ clim mcclim mcclim-layouts ];
   };
 
+  kons-9 = build-asdf-system rec {
+    pname = "kons-9";
+    version = "trunk";
+    src = pkgs.fetchFromGitHub {
+      owner = "kaveh808";
+      repo = "kons-9";
+      rev = "95ad44fac0566f445c4b7bd040339dcff75ee992";
+      sha256 = "19rl7372j9f1cv2kl55r8vyf4dhcz4way4hkjgysbxzrb1psp17n";
+    };
+    systems = [ "kons-9" "kons-9/testsuite" ];
+    lispLibs = with super; [
+      closer-mop trivial-main-thread trivial-backtrace cffi cl-opengl cl-glu
+      cl-glfw3 cl-paths-ttf zpb-ttf cl-vectors origin clobber
+      org_dot_melusina_dot_confidence
+    ];
+  };
+
   });
 
 in packages
