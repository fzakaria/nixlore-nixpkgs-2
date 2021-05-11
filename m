From: "Vincenzo Mantova" <xworld21@users.sf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! [ZHF] perlPackages.TextBibTeX: use lib instead of lib64 on aarch64
Date: Tue, 11 May 2021 10:37:09 +0000
Message-ID: <122567.patch.7f82ff1f5b4a@nixpkgs.nixlore.dev>
In-Reply-To: <122567@nixpkgs.nixlore.dev>
References: <122567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122567/commits/7f82ff1f5b4aa092598d2d228e43ae41219c874d
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d8a494857f9c..7bcdf6190c85 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -21779,7 +21779,7 @@ let
     };
   };
 
-  TextBibTeX = buildPerlModule ({
+  TextBibTeX = buildPerlModule {
     pname = "Text-BibTeX";
     version = "0.88";
     buildInputs = [ CaptureTiny ConfigAutoConf ExtUtilsLibBuilder ];
@@ -21787,6 +21787,8 @@ let
       url = "mirror://cpan/authors/id/A/AM/AMBS/Text-BibTeX-0.88.tar.gz";
       sha256 = "0b7lmjvfmypps1nw6nsdikgaakm0n0g4186glaqazg5xd1p5h55h";
     };
+    # libbtparse.so: cannot open shared object file (aarch64 only)
+    patches = [ ../development/perl-modules/TextBibTeX-use-lib-on-aarch64.patch ];
     perlPreHook = "export LD=$CC";
     perlPostHook = lib.optionalString stdenv.isDarwin ''
       oldPath="$(pwd)/btparse/src/libbtparse.dylib"
@@ -21802,10 +21804,7 @@ let
       description = "Interface to read and parse BibTeX files";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
-  } // lib.optionalAttrs stdenv.isAarch64 {
-    # libbtparse.so: cannot open shared object file (aarch64 only)
-    patches = [ ../development/perl-modules/TextBibTeX-use-lib-on-aarch64.patch ];
-  });
+  };
 
   TextBrew = buildPerlPackage {
     pname = "Text-Brew";
