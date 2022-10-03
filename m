From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.X11Protocol: drop unused pkgs.xlibsWrapper build input
Date: Mon, 03 Oct 2022 07:31:08 +0000
Message-ID: <194184.patch.cff9cc73cf88@nixpkgs.nixlore.dev>
In-Reply-To: <194184@nixpkgs.nixlore.dev>
References: <194184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194184/commits/cff9cc73cf885ef688a6db682b1b08d68bb2a1d3
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`perlPackages.X11Protocol` seems to define serialization format over the
UNIX (or TCP) socket. It does not rely on on any X11 libraries and does
not install ELF executables.

Tested the change with diffoscope: the change is a no-on for both
"out" and "devdoc" outputs.
---
 pkgs/top-level/perl-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 7b2cfb476228..b7507825a012 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -26970,8 +26970,6 @@ let
       url = "mirror://cpan/authors/id/S/SM/SMCCAM/X11-Protocol-0.56.tar.gz";
       hash = "sha256-3pbdbHwfJfMoeqevZJAr+ErKqo4MO7dqoWdjZ+BKCLc=";
     };
-    buildInputs = [ pkgs.xlibsWrapper ];
-    NIX_CFLAGS_LINK = "-lX11";
     doCheck = false; # requires an X server
     meta = {
       description = "Perl module for the X Window System Protocol, version 11";
