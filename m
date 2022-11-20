From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] haskellPackages: maralorn adopts packages from peti
Date: Sun, 20 Nov 2022 08:35:50 +0000
Message-ID: <202022.patch.1a14b05aa3d1@nixpkgs.nixlore.dev>
In-Reply-To: <202022@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022/commits/1a14b05aa3d1e1da96cbabd6e39c2fb29ba2e435
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/main.yaml              |  6 ++++--
 .../development/haskell-modules/hackage-packages.nix | 12 ++++++++----
 2 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 6ceb461aba49..8dc81bb7f08e 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -295,6 +295,9 @@ package-maintainers:
     - ghcide
     - haskell-language-server
     - hedgehog
+    - hledger
+    - hledger-ui
+    - hledger-web
     - hlint
     - hmatrix
     - hspec-discover
@@ -302,6 +305,7 @@ package-maintainers:
     - matrix-client
     - neuron
     - optics
+    - pandoc
     - paths
     - postgresql-simple
     - reflex-dom
@@ -333,8 +337,6 @@ package-maintainers:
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
