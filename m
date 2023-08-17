From: "Ben Orchard" <thefirstmuffinman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.posix-api: unbreak
Date: Thu, 17 Aug 2023 14:20:31 +0000
Message-ID: <249745.patch.860052e2c801@nixpkgs.nixlore.dev>
In-Reply-To: <249745@nixpkgs.nixlore.dev>
References: <249745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249745/commits/860052e2c8015618a23760e985437e77930b4911
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 ++++++---
 .../configuration-hackage2nix/broken.yaml                | 1 -
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 68eae72d7e9b..115f20c2722f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2738,9 +2738,12 @@ self: super: {
   # https://github.com/NixOS/nixpkgs/pull/220972#issuecomment-1484017192
   ffmpeg-light = super.ffmpeg-light.override { ffmpeg = pkgs.ffmpeg_4; };
 
-  # posix-api has had broken tests since 2020 (until at least 2023-01-11)
-  # raehik has a fix pending: https://github.com/andrewthad/posix-api/pull/14
-  posix-api = dontCheck super.posix-api;
+  posix-api = super.posix-api.overrideScope (lself: lsuper: {
+    primitive-unlifted = lself.primitive-unlifted_2_1_0_0;
+
+    # need new run-st because old requires primitive-unlifted <0.2
+    run-st = lself.run-st_0_1_3_2;
+  });
 
   # bytestring <0.11.0, optparse-applicative <0.13.0
   # https://github.com/kseo/sfnt2woff/issues/1
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index d87a81e7a689..ff337a6ecc35 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -4408,7 +4408,6 @@ broken-packages:
   - posit
   - positron
   - posix-acl
-  - posix-api # failure in updateAutotoolsGnuConfigScriptsPhase in job https://hydra.nixos.org/build/230954850 at 2023-08-16
   - posix-realtime
   - posix-waitpid
   - posplyu # failure in updateAutotoolsGnuConfigScriptsPhase in job https://hydra.nixos.org/build/230957556 at 2023-08-16
