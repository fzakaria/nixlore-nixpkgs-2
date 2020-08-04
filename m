From: "Andreas Fuchs" <asf@boinkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] emacs: Use stdenv.libc instead of .glibc
Date: Tue, 04 Aug 2020 03:47:36 +0000
Message-ID: <94637.patch.0d15ea950066@nixpkgs.nixlore.dev>
In-Reply-To: <94637@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637/commits/0d15ea9500664a3b4e98dc1c837a809b61785b77
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latter doesn't exist on Darwin (and, presumably, other targets as
well). This change allows emacsGcc from emacs-overlay to attempt to
build where previously, the derivation would error out.
---
 pkgs/applications/editors/emacs/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index 69bb51e10f20..0d7c31b8d86d 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -70,7 +70,7 @@ in stdenv.mkDerivation {
       libPath = lib.concatStringsSep ":" [
         "${lib.getLib libgccjit}/lib/gcc/${targetPlatform.config}/${libgccjit.version}"
         "${lib.getLib stdenv.cc.cc}/lib"
-        "${lib.getLib stdenv.glibc}/lib"
+        "${lib.getLib stdenv.libc}/lib"
       ];
     in ''
       substituteInPlace lisp/emacs-lisp/comp.el --replace \
