From: =?utf-8?q?Stanis=C5=82aw_Barzowski?= <stanislaw.barzowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Use perl.withPackages instead of changing PERL5LIB manually.
Date: Mon, 21 Jun 2021 14:37:09 +0000
Message-ID: <127683.patch.4c9900e69f44@nixpkgs.nixlore.dev>
In-Reply-To: <127683@nixpkgs.nixlore.dev>
References: <127683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127683/commits/4c9900e69f44ec9699132dca3b508f87f0562edd
X-GitHub-Login: sbarzowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/version-management/gitolite/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/gitolite/default.nix b/pkgs/applications/version-management/gitolite/default.nix
index dceb69863fd5..eef60b4a5655 100644
--- a/pkgs/applications/version-management/gitolite/default.nix
+++ b/pkgs/applications/version-management/gitolite/default.nix
@@ -29,8 +29,7 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     wrapProgram $out/bin/gitolite-shell \
-      --prefix PATH : ${lib.makeBinPath [ git perl ]} \
-      --prefix PERL5LIB : "${with perlPackages; makePerlPath [ JSON ]}"
+      --prefix PATH : ${lib.makeBinPath [ git perl.withPackages (p: [ p.JSON ])]}
   '';
 
   installPhase = ''
