From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "Revert "treewide: fix nodejs-18_x references""
Date: Fri, 16 Jun 2023 18:29:35 +0000
Message-ID: <238130.patch.1cb5ea4f1d2f@nixpkgs.nixlore.dev>
In-Reply-To: <238130@nixpkgs.nixlore.dev>
References: <238130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238130/commits/1cb5ea4f1d2f6d3eaff510ead31937866a48e4fa
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 25afafe25b6f39f8e26101c43d09956ca90b8331.
---
 pkgs/servers/psitransfer/node-composition.nix | 2 +-
 pkgs/tools/security/onlykey/onlykey.nix       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/psitransfer/node-composition.nix b/pkgs/servers/psitransfer/node-composition.nix
index a923391dfbed..7b360d03dcf0 100644
--- a/pkgs/servers/psitransfer/node-composition.nix
+++ b/pkgs/servers/psitransfer/node-composition.nix
@@ -2,7 +2,7 @@
 
 {pkgs ? import <nixpkgs> {
     inherit system;
-  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-18_x"}:
+  }, system ? builtins.currentSystem, nodejs ? pkgs.nodejs_18}:
 
 let
   nodeEnv = import ../../development/node-packages/node-env.nix {
diff --git a/pkgs/tools/security/onlykey/onlykey.nix b/pkgs/tools/security/onlykey/onlykey.nix
index a8d2bdfe511c..22e8b6260737 100644
--- a/pkgs/tools/security/onlykey/onlykey.nix
+++ b/pkgs/tools/security/onlykey/onlykey.nix
@@ -2,7 +2,7 @@
 
 {pkgs ? import <nixpkgs> {
     inherit system;
-  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-18_x"}:
+  }, system ? builtins.currentSystem, nodejs ? pkgs.nodejs_18}:
 
 let
   nodeEnv = import ../../../development/node-packages/node-env.nix {
