From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] change metacopy source from darcs to github
Date: Sun, 06 Nov 2022 13:11:49 +0000
Message-ID: <199851.patch.a37eff552354@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851/commits/a37eff552354c343506946f382ee0332813b2764
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old source was unavailable
---
 pkgs/development/lisp-modules-lite/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/lisp-modules-lite/default.nix b/pkgs/development/lisp-modules-lite/default.nix
index 5795d96fb539..7f8c5d74bc74 100644
--- a/pkgs/development/lisp-modules-lite/default.nix
+++ b/pkgs/development/lisp-modules-lite/default.nix
@@ -2131,11 +2131,12 @@ in
   }) {};
 
   metacopy = callPackage (self: with self; lispDerivation {
-    src = pkgs.fetchdarcs {
+    src = pkgs.fetchFromGitHub {
+      owner = "hraban";
+      repo = "metacopy";
       name = "metacopy-src";
-      url = "http://dwim.hu/live/metacopy/";
-      rev = "d823378e31206959d8d0473186b26d67536b854b";
-      sha256 = "sha256-PZF851VEfD0crmwFpOJSt5qPwStfGoWdG4O5QlFgm/c=";
+      rev = "c9b530a6b87e8fa2ad979d7f5152e956245216ed";
+      sha256 = "K7r1fY8bSc8qsqOZBsjD1qHQ57GlhsvLBo8ady81nAE=";
     };
     lispSystem = "metacopy";
     lispDependencies = [ moptilities ];
