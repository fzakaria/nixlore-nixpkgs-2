From: "Alyssa Ross" <alyssa.ross@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hivex: enable parallel building
Date: Fri, 02 Dec 2022 12:03:54 +0000
Message-ID: <204098.patch.e1a0cb7f550d@nixpkgs.nixlore.dev>
In-Reply-To: <204098@nixpkgs.nixlore.dev>
References: <204098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204098/commits/e1a0cb7f550d1707bde7f1d44b327970cf9a2e61
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested at -j4.
---
 pkgs/development/libraries/hivex/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/hivex/default.nix b/pkgs/development/libraries/hivex/default.nix
index 9648354586e3..c0bc0e3faa63 100644
--- a/pkgs/development/libraries/hivex/default.nix
+++ b/pkgs/development/libraries/hivex/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
   ++ (with perlPackages; [ perl IOStringy ])
   ++ lib.optionals stdenv.isDarwin [ libintl ];
 
+  enableParallelBuilding = true;
+
   postInstall = ''
     wrapProgram $out/bin/hivexregedit \
         --set PERL5LIB "$out/${perlPackages.perl.libPrefix}" \
