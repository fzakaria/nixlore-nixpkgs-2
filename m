From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/62] Revert "rsync: Work around upstream cross-compilation issue"
Date: Wed, 31 Aug 2022 10:16:03 +0000
Message-ID: <189097.patch.f488d0023446@nixpkgs.nixlore.dev>
In-Reply-To: <189097@nixpkgs.nixlore.dev>
References: <189097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189097/commits/f488d002344626818814c08d0df9fafcc941dcc9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 49edde0905978bf3420498663c05ab4571da90a7.

Our packaged rsync version now contains the fix.

(cherry picked from commit bf0aa680881de6d6523b73b35b3f66977ded3c93)
---
 pkgs/applications/networking/sync/rsync/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index 42596962c50a..2038c0057ad8 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -50,14 +50,7 @@ mkDerivation rec {
     # disable the included zlib explicitly as it otherwise still compiles and
     # links them even.
     "--with-included-zlib=no"
-  ]
-  # Work around issue with cross-compilation:
-  #     configure.sh: error: cannot run test program while cross compiling
-  # Remove once 3.2.4 or more recent is released.
-  # The following PR should fix the cross-compilation issue.
-  # Test using `nix-build -A pkgsCross.aarch64-multiplatform.rsync`.
-  # https://github.com/WayneD/rsync/commit/b7fab6f285ff0ff3816b109a8c3131b6ded0b484
-  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "--enable-simd=no";
+  ];
 
   passthru.tests = { inherit (nixosTests) rsyncd; };
 
