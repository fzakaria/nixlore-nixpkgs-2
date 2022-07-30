From: "mat ess" <mat@mat.services>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Mark regex-rure broken on aarch64-darwin
Date: Sat, 30 Jul 2022 21:13:14 +0000
Message-ID: <184041.patch.20a0022eb41e@nixpkgs.nixlore.dev>
In-Reply-To: <184041@nixpkgs.nixlore.dev>
References: <184041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184041/commits/20a0022eb41ef011d7460918ea7419b89cb65c62
X-GitHub-Login: sloane-shark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-ghc-9.2.x.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
index c77a86913f61..856f9c25abb3 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
@@ -3,7 +3,7 @@
 with haskellLib;
 
 let
-  inherit (pkgs.stdenv.hostPlatform) isDarwin;
+  inherit (pkgs.stdenv.hostPlatform) isAarch64 isDarwin;
 in
 
 self: super: {
@@ -91,7 +91,9 @@ self: super: {
   bsb-http-chunked = dontCheck super.bsb-http-chunked;
 
   # need bytestring >= 0.11 which is only bundled with GHC >= 9.2
-  regex-rure = doDistribute (markUnbroken super.regex-rure);
+  # broken on aarch64-darwin, failing with this error message:
+  # https://github.com/haskell/c2hs/issues/33
+  regex-rure = doDistribute ((if isDarwin && isAarch64 then x: x else markUnbroken) super.regex-rure);
   jacinda = doDistribute super.jacinda;
 
   # 2022-08-01: Tests are broken on ghc 9.2.4: https://github.com/wz1000/HieDb/issues/46
