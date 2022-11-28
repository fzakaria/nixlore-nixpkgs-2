From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/90] haskellPackages: maralorn adopts packages from peti
Date: Mon, 28 Nov 2022 19:49:50 +0000
Message-ID: <203499.patch.c4f819c49c92@nixpkgs.nixlore.dev>
In-Reply-To: <203499@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499/commits/c4f819c49c922508ac18f42dfa6f3ec2f46a8780
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/main.yaml              |  6 ++++--
 .../development/haskell-modules/hackage-packages.nix | 12 ++++++++----
 2 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 35145003d8ae..5dd589edd345 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -300,6 +300,9 @@ package-maintainers:
     - ghcide
     - haskell-language-server
     - hedgehog
+    - hledger
+    - hledger-ui
+    - hledger-web
     - hlint
     - hmatrix
     - hspec-discover
@@ -307,6 +310,7 @@ package-maintainers:
     - matrix-client
     - neuron
     - optics
+    - pandoc
     - paths
     - postgresql-simple
     - reflex-dom
@@ -338,8 +342,6 @@ package-maintainers:
     - funcmp
     - git-annex
     - hledger-interest
-    - hledger-ui
-    - hledger-web
     - hopenssl
     - hsdns
     - hsemail
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 8dce37f8c569..9e7119b56ecf 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -138845,7 +138845,9 @@ self: {
        description = "Command-line interface for the hledger accounting system";
        license = lib.licenses.gpl3Only;
        mainProgram = "hledger";
-       maintainers = [ lib.maintainers.sternenseemann ];
+       maintainers = [
+         lib.maintainers.maralorn lib.maintainers.sternenseemann
+       ];
      }) {};
 
   "hledger-api" = callPackage
@@ -139124,7 +139126,7 @@ self: {
        description = "Curses-style terminal interface for the hledger accounting system";
        license = lib.licenses.gpl3Only;
        mainProgram = "hledger-ui";
-       maintainers = [ lib.maintainers.peti ];
+       maintainers = [ lib.maintainers.maralorn ];
      }) {};
 
   "hledger-vty" = callPackage
@@ -139181,7 +139183,7 @@ self: {
        description = "Web-based user interface for the hledger accounting system";
        license = lib.licenses.gpl3Only;
        mainProgram = "hledger-web";
-       maintainers = [ lib.maintainers.peti ];
+       maintainers = [ lib.maintainers.maralorn ];
      }) {};
 
   "hlibBladeRF" = callPackage
@@ -209693,7 +209695,9 @@ self: {
        description = "Conversion between markup formats";
        license = lib.licenses.gpl2Plus;
        mainProgram = "pandoc";
-       maintainers = [ lib.maintainers.sternenseemann ];
+       maintainers = [
+         lib.maintainers.maralorn lib.maintainers.sternenseemann
+       ];
      }) {};
 
   "pandoc-citeproc" = callPackage
