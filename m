From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-appservice-slack: Add simple test
Date: Wed, 29 Dec 2021 18:14:25 +0000
Message-ID: <152610.patch.2b91dfd19b83@nixpkgs.nixlore.dev>
In-Reply-To: <152610@nixpkgs.nixlore.dev>
References: <152610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152610/commits/2b91dfd19b838005c8b6af71cfc7509d40d5d319
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../matrix-appservice-slack/default.nix               | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
index 1ea8088967c8..bd4de337b122 100644
--- a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
+++ b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
@@ -1,4 +1,4 @@
-{ pkgs, nodejs, nodejs-slim, stdenv, fetchFromGitHub, lib, ... }:
+{ pkgs, nodejs, nodejs-slim, stdenv, fetchFromGitHub, lib, runCommand, matrix-appservice-slack }:
 let
   src = fetchFromGitHub {
     owner = "matrix-org";
@@ -12,9 +12,9 @@ let
     inherit (stdenv.hostPlatform) system;
     nodejs = nodejs-slim;
   };
+  pname = "matrix-appservice-slack";
 in
 nodePackages.package.override {
-  pname = "matrix-appservice-slack";
 
   inherit src;
 
@@ -34,6 +34,13 @@ nodePackages.package.override {
     --add-flags "$out/lib/node_modules/matrix-appservice-slack/lib/app.js"
   '';
 
+  passthru.tests = {
+    simple = runCommand "${pname}-test" {} ''
+      ${matrix-appservice-slack}/bin/matrix-appservice-slack --help > $out
+      [ -s $out ]
+    '';
+  };
+
   meta = with lib; {
     description = "A Matrix <--> Slack bridge";
     maintainers = with maintainers; [ beardhatcode ];
