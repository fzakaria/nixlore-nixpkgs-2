From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.readline: Fix up to build
Date: Fri, 05 Feb 2021 06:56:23 +0000
Message-ID: <111985.patch.11621c887292@nixpkgs.nixlore.dev>
In-Reply-To: <111985@nixpkgs.nixlore.dev>
References: <111985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111985/commits/11621c887292782ea271285a5d687165180f104c
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix  | 7 ++++---
 .../haskell-modules/configuration-hackage2nix.yaml         | 1 -
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 45d1e474efef..e6bfbe7e82b2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1491,9 +1491,10 @@ self: super: {
   gi-xlib = assert super.gi-xlib.version == "2.0.8"; self.gi-xlib_2_0_9;
 
   # Readline uses Distribution.Simple from Cabal 2, in a way that is not
-  # compatible with Cabal 3
-  readline = unmarkBroken (
-    appendPatch super.readline ./patches/readline-fix-for-cabal-3.patch);
+  # compatible with Cabal 3.  There does not appear to be an upstream
+  # repo that we can pull this patch from, so we unfortunately have to
+  # carry it in nixpkgs.
+  readline = appendPatch super.readline ./patches/readline-fix-for-cabal-3.patch;
 
   # INSERT NEW OVERRIDES ABOVE THIS LINE
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index bfc337871b38..e4370764d7bf 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -9053,7 +9053,6 @@ broken-packages:
   - read-bounded
   - read-ctags
   - read-io
-  - readline
   - readline-statevar
   - readme-lhs
   - readpyc
