From: "Tom Prince" <tom.prince@private.storage>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix some places where python2 packages fail to evaluate.
Date: Thu, 02 Dec 2021 20:59:36 +0000
Message-ID: <148329.patch.f792b120516d@nixpkgs.nixlore.dev>
In-Reply-To: <148329@nixpkgs.nixlore.dev>
References: <148329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148329/commits/f792b120516d535e4d5e036c38f11630ea593c80
X-GitHub-Login: tomprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I unfortunately still depend on some python2 packages. It appears
that these two packages fail to evaluate, in a way that `tryEval`
doesn't catch. This changes them to be explicitly disabled there.

(cherry picked from commit deaec9f2890f900c74b6fe3fa698092c16fde320)

This also includes disabling tensorflow-bin_2 which has been removed
from master.
---
 pkgs/top-level/python-packages.nix  | 2 ++
 pkgs/top-level/python2-packages.nix | 5 ++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b02145a16087..557cb74c7ce2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -540,6 +540,8 @@ in {
 
   appdirs = callPackage ../development/python-modules/appdirs { };
 
+  appleseed = toPythonModule (pkgs.appleseed.override { python3 = self.python; });
+
   applicationinsights = callPackage ../development/python-modules/applicationinsights { };
 
   appnope = callPackage ../development/python-modules/appnope { };
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index f9f9dc3bdb66..43342d861027 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -12,7 +12,7 @@ with self; with super; {
     inherit (pkgs) antlr4;
   };
 
-  appleseed = toPythonModule (pkgs.appleseed.override { inherit (self) python; });
+  appleseed = disabled super.appleseed;
 
   application = callPackage ../development/python-modules/application { };
 
@@ -625,6 +625,9 @@ with self; with super; {
 
   tarman = callPackage ../development/python-modules/tarman { };
 
+  tensorflow-bin = disabled super.tensorflow-bin;
+  tensorflow-bin_2 = disabled super.tensorflow-bin_2;
+
   thumbor = callPackage ../development/python-modules/thumbor { };
 
   tmdb3 = callPackage ../development/python-modules/tmdb3 { };
