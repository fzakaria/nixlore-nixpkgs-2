From: =?utf-8?q?Stanis=C5=82aw_Barzowski?= <stanislaw.barzowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gitolite: add JSON perl package to the environment
Date: Mon, 21 Jun 2021 14:37:08 +0000
Message-ID: <127683.patch.1f28cff9ea8e@nixpkgs.nixlore.dev>
In-Reply-To: <127683@nixpkgs.nixlore.dev>
References: <127683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127683/commits/1f28cff9ea8e65894a5cfd7435a254710bbcbbce
X-GitHub-Login: sbarzowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it, `ssh gitolite@yourserver info --json` doesn't work.
---
 pkgs/applications/version-management/gitolite/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/gitolite/default.nix b/pkgs/applications/version-management/gitolite/default.nix
index 8dd2766ff0ed..dceb69863fd5 100644
--- a/pkgs/applications/version-management/gitolite/default.nix
+++ b/pkgs/applications/version-management/gitolite/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, git, lib, makeWrapper, nettools, perl }:
+{ stdenv, fetchFromGitHub, git, lib, makeWrapper, nettools, perl, perlPackages }:
 
 stdenv.mkDerivation rec {
   pname = "gitolite";
@@ -29,7 +29,8 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     wrapProgram $out/bin/gitolite-shell \
-      --prefix PATH : ${lib.makeBinPath [ git perl ]}
+      --prefix PATH : ${lib.makeBinPath [ git perl ]} \
+      --prefix PERL5LIB : "${with perlPackages; makePerlPath [ JSON ]}"
   '';
 
   installPhase = ''
