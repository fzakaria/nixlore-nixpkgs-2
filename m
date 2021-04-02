From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] hedgedoc: fix NODE_PATH
Date: Fri, 02 Apr 2021 16:27:08 +0000
Message-ID: <118337.patch.16b61e70d4af@nixpkgs.nixlore.dev>
In-Reply-To: <118337@nixpkgs.nixlore.dev>
References: <118337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118337/commits/16b61e70d4afe86c5b9f12fccbbcac7c3d7d46e0
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hedgedoc.nix                   | 2 +-
 pkgs/servers/web-apps/hedgedoc/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/hedgedoc.nix b/nixos/tests/hedgedoc.nix
index 456884d0467f..333bad7e7bd6 100644
--- a/nixos/tests/hedgedoc.nix
+++ b/nixos/tests/hedgedoc.nix
@@ -11,7 +11,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
       services = {
         hedgedoc = {
           enable = true;
-          configuration.dbURL = "sqlite:///var/lib/hedgedoc/hedgedoc.db";
+          configuration.dbURL = "sqlite:///var/lib/codimd/codimd.db";
         };
       };
     };
diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
index 9fdaafbd24ab..b0fa019a7073 100644
--- a/pkgs/servers/web-apps/hedgedoc/default.nix
+++ b/pkgs/servers/web-apps/hedgedoc/default.nix
@@ -54,7 +54,7 @@ mkYarnPackage rec {
     EOF
     chmod +x $out/bin/hedgedoc
     wrapProgram $out/bin/hedgedoc \
-      --set NODE_PATH "$out/lib/node_modules"
+      --set NODE_PATH "$out/node_modules"
 
     runHook postDist
   '';
