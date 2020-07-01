From: "Federico Rampazzo" <frampone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Percona-Toolkit: use shortenPerlShebang as nativeBuildInputs
Date: Wed, 01 Jul 2020 08:35:48 +0000
Message-ID: <91921.patch.0a612f423119@nixpkgs.nixlore.dev>
In-Reply-To: <91921@nixpkgs.nixlore.dev>
References: <91921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91921/commits/0a612f423119fd3de483ae4c5cd33c1cc2b6194b
X-GitHub-Login: framp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/development/perl-modules/Percona-Toolkit/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/perl-modules/Percona-Toolkit/default.nix b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
index 7f13ffc4b6c7..85feee36b508 100644
--- a/pkgs/development/perl-modules/Percona-Toolkit/default.nix
+++ b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
@@ -10,7 +10,8 @@ buildPerlPackage {
     sha256 = "0xk4h4dzl80kf97lbx0nznx9ajrb6kkg7k3iwca3rj6f3rqggv9y";
   };
   outputs = [ "out" ];
-  buildInputs = [ DBDmysql DBI IOSocketSSL TermReadKey shortenPerlShebang ];
+  nativeBuildInputs = [ shortenPerlShebang ];
+  buildInputs = [ DBDmysql DBI IOSocketSSL TermReadKey ];
   postInstall = ''
     shortenPerlShebang $(grep -l "/bin/env perl" $out/bin/*)
   '';
