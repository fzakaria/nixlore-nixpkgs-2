From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perlPackages.ModuleBuild: fix cross-compilation
Date: Tue, 21 Mar 2023 22:16:21 +0000
Message-ID: <222427.patch.ad5be9cd0fab@nixpkgs.nixlore.dev>
In-Reply-To: <222427@nixpkgs.nixlore.dev>
References: <222427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222427/commits/ad5be9cd0fab43484c45203f33d9aea06170d5a8
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a6e747abbeca..a32bfc838061 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -15233,6 +15233,9 @@ let
       url = "mirror://cpan/authors/id/L/LE/LEONT/Module-Build-0.4231.tar.gz";
       hash = "sha256-fg9MaSwXQMGshOoU1+o9i8eYsvsmwJh3Ip4E9DCytxc=";
     };
+    nativeBuildInputs =
+      # Override default intepreter perl.mini, which do not support dynamic linking
+      lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.perl;
     meta = {
       description = "Build and install Perl modules";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
