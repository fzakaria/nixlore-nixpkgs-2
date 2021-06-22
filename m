From: =?utf-8?q?Stanis=C5=82aw_Barzowski?= <stanislaw.barzowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Use perl.withPackages instead of changing PERL5LIB manually.
Date: Tue, 22 Jun 2021 13:15:43 +0000
Message-ID: <127799.patch.d4538963d4cf@nixpkgs.nixlore.dev>
In-Reply-To: <127799@nixpkgs.nixlore.dev>
References: <127799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127799/commits/d4538963d4cf950c190b88568dbd4e84602f6d2f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
(cherry picked from commit 4c9900e69f44ec9699132dca3b508f87f0562edd)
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
