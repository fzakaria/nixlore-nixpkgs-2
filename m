From: =?utf-8?q?Julio_C=C3=A9sar?= <zzantares@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unbreak beam-core by means of doJailbreak
Date: Wed, 04 Aug 2021 19:39:35 +0000
Message-ID: <132692.patch.f6c89107362e@nixpkgs.nixlore.dev>
In-Reply-To: <132692@nixpkgs.nixlore.dev>
References: <132692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132692/commits/f6c89107362e0fa8ebb7e90796a664d713e36acc
X-GitHub-Login: zzantares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix   | 6 +++++-
 .../haskell-modules/configuration-hackage2nix/broken.yaml   | 1 -
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5e37032e35c4..e90fffbb4982 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1011,10 +1011,14 @@ self: super: {
   # https://github.com/mgajda/json-autotype/issues/25
   json-autotype = dontCheck super.json-autotype;
 
+  # Requires dlist <0.9 but it works fine with dlist-1.0
+  # https://github.com/haskell-beam/beam/issues/581
+  beam-core = doJailbreak super.beam-core;
+
   # Requires pg_ctl command during tests
   beam-postgres = overrideCabal super.beam-postgres (drv: {
     testToolDepends = (drv.testToolDepends or []) ++ [pkgs.postgresql];
-    });
+  });
 
   # Fix for base >= 4.11
   scat = overrideCabal super.scat (drv: {
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index d57933f1a4ae..79ecf03a21dd 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -305,7 +305,6 @@ broken-packages:
   - bdo
   - beam
   - beamable
-  - beam-core
   - bech32
   - bed-and-breakfast
   - beeminder-api
