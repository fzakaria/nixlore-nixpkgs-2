From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: do not remove regexp/syntax/make_perl_groups.pl
Date: Thu, 29 Sep 2022 09:57:46 +0000
Message-ID: <193493.patch.763a36ce41ad@nixpkgs.nixlore.dev>
In-Reply-To: <193493@nixpkgs.nixlore.dev>
References: <193493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193493/commits/763a36ce41ada43f36a9d6435ca5da38e60ab6d8
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change keeps the regexp/syntax/make_perl_groups.pl file even though
it contains invalid shebang. It is not used by the test suite and there
is no reason to remove it. In fact, it is confusing when some files used
to generate Go code in standard library are missing in the package.
---
 pkgs/development/compilers/go/1.18.nix | 3 ---
 pkgs/development/compilers/go/1.19.nix | 3 ---
 2 files changed, 6 deletions(-)

diff --git a/pkgs/development/compilers/go/1.18.nix b/pkgs/development/compilers/go/1.18.nix
index c3ec8ceac009..cbbe6addf6d0 100644
--- a/pkgs/development/compilers/go/1.18.nix
+++ b/pkgs/development/compilers/go/1.18.nix
@@ -138,9 +138,6 @@ stdenv.mkDerivation rec {
 
   preInstall = ''
     rm -r pkg/obj
-    # Contains the wrong perl shebang when cross compiling,
-    # since it is not used for anything we can deleted as well.
-    rm src/regexp/syntax/make_perl_groups.pl
   '' + (if (stdenv.buildPlatform != stdenv.hostPlatform) then ''
     mv bin/*_*/* bin
     rmdir bin/*_*
diff --git a/pkgs/development/compilers/go/1.19.nix b/pkgs/development/compilers/go/1.19.nix
index 34d4c0d9d2c2..4319a91487e5 100644
--- a/pkgs/development/compilers/go/1.19.nix
+++ b/pkgs/development/compilers/go/1.19.nix
@@ -138,9 +138,6 @@ stdenv.mkDerivation rec {
 
   preInstall = ''
     rm -r pkg/obj
-    # Contains the wrong perl shebang when cross compiling,
-    # since it is not used for anything we can deleted as well.
-    rm src/regexp/syntax/make_perl_groups.pl
   '' + (if (stdenv.buildPlatform != stdenv.hostPlatform) then ''
     mv bin/*_*/* bin
     rmdir bin/*_*
