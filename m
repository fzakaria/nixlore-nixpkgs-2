From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <k@galkowski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/31] lisp-modules: use meta.mainProgram before pname
Date: Tue, 28 Feb 2023 20:03:02 +0000
Message-ID: <218870.patch.819d1d78e3ef@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870/commits/819d1d78e3efacf0be2e6b9097f5e8566ba34688
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/nix-cl.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lisp-modules/nix-cl.nix b/pkgs/development/lisp-modules/nix-cl.nix
index 1716862a602d..fc0d68372a09 100644
--- a/pkgs/development/lisp-modules/nix-cl.nix
+++ b/pkgs/development/lisp-modules/nix-cl.nix
@@ -113,7 +113,7 @@ let
       pkg,
 
       # Name of the Lisp executable
-      program ? pkg.pname,
+      program ? pkg.meta.mainProgram or pkg.pname,
 
       # General flags to the Lisp executable
       flags ? [],
@@ -289,7 +289,7 @@ let
   wrapLisp = {
     pkg
     , faslExt
-    , program ? pkg.pname
+    , program ? pkg.meta.mainProgram or pkg.pname
     , flags ? []
     , asdf ? pkgs.asdf_3_3
     , packageOverrides ? (self: super: {})
