From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: fix nodejs-18_x references
Date: Wed, 07 Jun 2023 09:44:55 +0000
Message-ID: <236424.patch.45ab84278aa5@nixpkgs.nixlore.dev>
In-Reply-To: <236424@nixpkgs.nixlore.dev>
References: <236424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236424/commits/45ab84278aa5d8ca252da2c28f11272ea632fd3d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're aliases and therefore break eval

(cherry picked from commit 0912ad928f862e2e901f509e6b84c19dc930095d)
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
