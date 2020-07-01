From: "Federico Rampazzo" <frampone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Percona-Toolkit: use shortenPerlShebang
Date: Wed, 01 Jul 2020 08:35:47 +0000
Message-ID: <91921.patch.2fbb4066ef3c@nixpkgs.nixlore.dev>
In-Reply-To: <91921@nixpkgs.nixlore.dev>
References: <91921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91921/commits/2fbb4066ef3c59a2f6c86ca12aceb32275227e19
X-GitHub-Login: framp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed because the interpreter line have a length limit on various platforms
---
 pkgs/development/perl-modules/Percona-Toolkit/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/perl-modules/Percona-Toolkit/default.nix b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
index 58ccd2bc8be2..7f13ffc4b6c7 100644
--- a/pkgs/development/perl-modules/Percona-Toolkit/default.nix
+++ b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, buildPerlPackage, DBDmysql, DBI, IOSocketSSL, TermReadKey }:
+{ lib, fetchFromGitHub, buildPerlPackage, DBDmysql, DBI, IOSocketSSL, TermReadKey, shortenPerlShebang }:
 
 buildPerlPackage {
   pname = "Percona-Toolkit";
@@ -10,7 +10,10 @@ buildPerlPackage {
     sha256 = "0xk4h4dzl80kf97lbx0nznx9ajrb6kkg7k3iwca3rj6f3rqggv9y";
   };
   outputs = [ "out" ];
-  buildInputs = [ DBDmysql DBI IOSocketSSL TermReadKey ];
+  buildInputs = [ DBDmysql DBI IOSocketSSL TermReadKey shortenPerlShebang ];
+  postInstall = ''
+    shortenPerlShebang $(grep -l "/bin/env perl" $out/bin/*)
+  '';
   meta = {
     description = ''Collection of advanced command-line tools to perform a variety of MySQL and system tasks.'';
     homepage = "http://www.percona.com/software/percona-toolkit";
