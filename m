From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] haskell-updates: add dot slash to commands in maintainer docs
Date: Wed, 12 May 2021 13:53:12 +0000
Message-ID: <122728.patch.dcc4f8ee24b1@nixpkgs.nixlore.dev>
In-Reply-To: <122728@nixpkgs.nixlore.dev>
References: <122728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122728/commits/dcc4f8ee24b1441e9cc011a57b5b2e0a80c853e0
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/HACKING.md | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
index d1779c88fd20..433865dbd6ca 100644
--- a/pkgs/development/haskell-modules/HACKING.md
+++ b/pkgs/development/haskell-modules/HACKING.md
@@ -34,13 +34,13 @@ In this section we create the PR for merging `haskell-updates` into `master`.
 1.  Update the Hackage package set used by Nixpkgs and create a commit:
 
     ```console
-    $ maintainers/scripts/haskell/update-hackage.sh --do-commit
+    $ ./maintainers/scripts/haskell/update-hackage.sh --do-commit
     ```
 
 1.  Regenerate the Haskell package set used in Nixpkgs and create a commit:
 
     ```console
-    $ maintainers/scripts/haskell/regenerate-hackage-packages.sh --do-commit
+    $ ./maintainers/scripts/haskell/regenerate-hackage-packages.sh --do-commit
     ```
 
 1.  Push these commits to the Nixpkgs repository.
@@ -90,8 +90,8 @@ jobset, you should generate a build report to notify maintainers of their
 newly broken packages.  You can do that with the following commands:
 
 ```console
-$ maintainers/scripts/haskell/hydra-report.hs get-report
-$ maintainers/scripts/haskell/hydra-report.hs ping-maintainers
+$ ./maintainers/scripts/haskell/hydra-report.hs get-report
+$ ./maintainers/scripts/haskell/hydra-report.hs ping-maintainers
 ```
 
 The `hyda-report.hs ping-maintainers` command generates a Markdown document
@@ -135,8 +135,8 @@ Packages that do not get fixed can be marked broken with the following
 commands.  First check which packages are broken:
 
 ```console
-$ maintainers/scripts/haskell/hydra-report.hs get-report
-$ maintainers/scripts/haskell/hydra-report.hs mark-broken-list
+$ ./maintainers/scripts/haskell/hydra-report.hs get-report
+$ ./maintainers/scripts/haskell/hydra-report.hs mark-broken-list
 ```
 
 This shows a list of packages that reported a build failure on `x86_64-linux` on Hydra.
@@ -144,7 +144,7 @@ This shows a list of packages that reported a build failure on `x86_64-linux` on
 Next, run the following command:
 
 ```console
-$ maintainers/scripts/haskell/mark-broken.sh --do-commit
+$ ./maintainers/scripts/haskell/mark-broken.sh --do-commit
 ```
 
 This first opens up an editor with the broken package list.  Some of these
