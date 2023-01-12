From: "Alyssa Ross" <alyssa.ross@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] hivex: enable parallel building
Date: Thu, 12 Jan 2023 12:31:05 +0000
Message-ID: <210346.patch.39fd1c608c5a@nixpkgs.nixlore.dev>
In-Reply-To: <210346@nixpkgs.nixlore.dev>
References: <210346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210346/commits/39fd1c608c5ac7d381c4fde36000ad8c7f800c47
X-GitHub-Login: linsui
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
