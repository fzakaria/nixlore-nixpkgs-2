From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.gpgme: disable
Date: Wed, 22 Feb 2023 22:31:21 +0000
Message-ID: <217760.patch.a475d5125ca1@nixpkgs.nixlore.dev>
In-Reply-To: <217760@nixpkgs.nixlore.dev>
References: <217760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217760/commits/a475d5125ca11bf98187d7b8aae7818f55e52e02
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't manage to find a Python interpreter.
---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 63deb5a1a184..006d4590e8fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4046,10 +4046,10 @@ self: super: with self; {
 
   gplaycli = callPackage ../development/python-modules/gplaycli { };
 
-  gpgme = toPythonModule (pkgs.gpgme.override {
+  gpgme = disabledIf (pythonAtLeast "3.11") (toPythonModule (pkgs.gpgme.override {
     pythonSupport = true;
     inherit python;
-  });
+  }));
 
   gphoto2 = callPackage ../development/python-modules/gphoto2 { };
 
