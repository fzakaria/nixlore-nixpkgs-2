From: "Andreas Fuchs" <asf@boinkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] emacs: Use stdenv.cc.libc instead of plain .libc
Date: Tue, 04 Aug 2020 03:47:41 +0000
Message-ID: <94637.patch.ad7a3fb3f691@nixpkgs.nixlore.dev>
In-Reply-To: <94637@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637/commits/ad7a3fb3f691a12fc95ecee91995fd2f440701b1
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the portable way to address the system-appropriate libc,
better than conditionalizing by (darwin/GNU) system or using either
one.
---
 pkgs/applications/editors/emacs/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index dcbefb884317..be4b343f4e58 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -72,7 +72,7 @@ in stdenv.mkDerivation {
           "${lib.getLib libgccjit}/lib"
           "${lib.getLib libgccjit}/lib/gcc/${targetPlatform.config}/${libgccjit.version}"
           "${lib.getLib stdenv.cc.cc}/lib"
-          "${lib.getLib stdenv.libc}/lib"
+          "${lib.getLib stdenv.cc.libc}/lib"
         ]));
     in ''
       substituteInPlace lisp/emacs-lisp/comp.el --replace \
