From: "Smaug123" <patrick+github@patrickstevens.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tqdm: allow disabling Pandas
Date: Sat, 06 Nov 2021 19:11:24 +0000
Message-ID: <144917.patch.ae266c00c06d@nixpkgs.nixlore.dev>
In-Reply-To: <144917@nixpkgs.nixlore.dev>
References: <144917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144917/commits/ae266c00c06d7f6ff85569a541ff901049b55926
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tqdm/default.nix | 5 ++++-
 pkgs/top-level/python-packages.nix               | 2 +-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tqdm/default.nix b/pkgs/development/python-modules/tqdm/default.nix
index 606308f88967..e075eb886aa4 100644
--- a/pkgs/development/python-modules/tqdm/default.nix
+++ b/pkgs/development/python-modules/tqdm/default.nix
@@ -10,6 +10,9 @@
 , pandas
 , rich
 , tkinter
+# tqdm integrates with pandas dataframes, but not all consumers of tqdm care about
+# this large dependency
+, usePandas ? true
 }:
 
 buildPythonPackage rec {
@@ -35,7 +38,7 @@ buildPythonPackage rec {
     tkinter
   ] ++
     # pandas is not supported on i686 or risc-v
-    lib.optional (!stdenv.isi686 && !stdenv.hostPlatform.isRiscV) pandas;
+    lib.optional (usePandas && !stdenv.isi686 && !stdenv.hostPlatform.isRiscV) pandas;
 
   # Remove performance testing.
   # Too sensitive for on Hydra.
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 595967fa63b3..ffb5738581d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4631,7 +4631,7 @@ in {
 
   matchpy = callPackage ../development/python-modules/matchpy { };
 
-  mathlibtools = callPackage ../development/python-modules/mathlibtools { };
+  mathlibtools = callPackage ../development/python-modules/mathlibtools { tqdm = callPackage ../development/python-modules/tqdm { usePandas = false; }; };
 
   matplotlib = callPackage ../development/python-modules/matplotlib/default.nix {
     stdenv = if stdenv.isDarwin then pkgs.clangStdenv else pkgs.stdenv;
