From: "Siva Mahadevan" <me@svmhdvn.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/32] remove override on lens
Date: Wed, 24 Jun 2020 19:36:35 +0000
Message-ID: <91435.patch.f4db0423f7a2@nixpkgs.nixlore.dev>
In-Reply-To: <91435@nixpkgs.nixlore.dev>
References: <91435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91435/commits/f4db0423f7a2fb8bba802b49bfb78501e7a84e15
X-GitHub-Login: svmhdvn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7a25a3d3aede..b6b18906e406 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -729,15 +729,12 @@ self: super: {
 
   # https://github.com/basvandijk/case-insensitive/issues/24
   # Still needed as HUnit < 1.6
-  case-insensitive = doJailbreak super.case-insensitive;
+  #case-insensitive = doJailbreak super.case-insensitive;
 
   # https://github.com/hvr/uuid/issues/28
   uuid-types = doJailbreak super.uuid-types;
   uuid = doJailbreak super.uuid;
 
-  # https://github.com/ekmett/lens/issues/713
-  lens = disableCabalFlag super.lens "test-doctests";
-
   # https://github.com/haskell/fgl/issues/60
   # Needed for QuickCheck < 2.10
   fgl = dontCheck super.fgl;
