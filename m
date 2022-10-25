From: "Luke Gorrie" <luke@nuddy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lispPackages_new.kons-9: init at 2022-11-05
Date: Tue, 25 Oct 2022 08:47:37 +0000
Message-ID: <197694.patch.62acee1b18fa@nixpkgs.nixlore.dev>
In-Reply-To: <197694@nixpkgs.nixlore.dev>
References: <197694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197694/commits/62acee1b18faf8d23015c2d9649482d7e62bee7b
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-new/packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/lisp-modules-new/packages.nix b/pkgs/development/lisp-modules-new/packages.nix
index 7f1e17376654..3cde7ef8c159 100644
--- a/pkgs/development/lisp-modules-new/packages.nix
+++ b/pkgs/development/lisp-modules-new/packages.nix
@@ -344,7 +344,21 @@ let
     lispLibs = with ql; [ alexandria trivia fset float-features split-sequence uiop
                           trivial-garbage fiasco yason trivial-benchmark
                           html-entities ];
+  };
 
+  kons-9 = build-asdf-system {
+    pname = "kons-9";
+    version = "2022-11-05";
+    src = pkgs.fetchFromGitHub {
+      owner = "kaveh808";
+      repo = "kons-9";
+      rev = "308b1215b9fb964d55be528511e68d84e6de2c03";
+      sha256 = "sha256-1GZ+zycQ5xNMHVrNbW7zTL+u69TFQI/dpZBphqekFyo=";
+    };
+    lispLibs = with ql; [
+      closer-mop trivial-main-thread trivial-backtrace cffi cl-opengl
+      cl-glu cl-glfw3 cl-vectors cl-paths-ttf clobber origin
+    ];
   };
 
   };
