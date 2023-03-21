From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perlPackages.FileBaseDir: fix cross-compilation
Date: Tue, 21 Mar 2023 22:16:22 +0000
Message-ID: <222427.patch.8795962f6d8b@nixpkgs.nixlore.dev>
In-Reply-To: <222427@nixpkgs.nixlore.dev>
References: <222427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222427/commits/8795962f6d8bc490b5a9fca2d4ef432eb805e178
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a32bfc838061..1784c325fde6 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -9015,6 +9015,9 @@ let
       url = "mirror://cpan/authors/id/K/KI/KIMRYAN/File-BaseDir-0.08.tar.gz";
       hash = "sha256-wGX80+LyKudpk3vMlxuR+AKU1QCfrBQL+6g799NTBeM=";
     };
+    nativeBuildInputs =
+      # Override default intepreter perl.mini, which do not support dynamic linking
+      lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.perl;
     configurePhase = ''
       runHook preConfigure
       perl Build.PL PREFIX="$out" prefix="$out"
