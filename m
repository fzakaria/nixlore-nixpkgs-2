From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-appservice-slack: Slim down dependencies
Date: Wed, 29 Dec 2021 18:14:24 +0000
Message-ID: <152610.patch.c66c1afaadf7@nixpkgs.nixlore.dev>
In-Reply-To: <152610@nixpkgs.nixlore.dev>
References: <152610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152610/commits/c66c1afaadf7714e18abef4ffeb12f3905bf3809
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the setup of the node env and npm packages in general,
the resulting nix derivations contain a lot of unwanted dependencies.
In the the case of matrix-appservice-slack, this includes a fully
functional gcc which is required to build native bindings but is
unnecessary at runtime, as well as a full nodejs toolchain,
including tooling like npm and the like.

Switching to nodejs-slim and patching over node paths, in addition with
stripping debug symbols from native bindings, mitigates this a lot,
resulting in a massively reduced closure.
---
 .../matrix-appservice-slack/default.nix        | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
index eb3d82e14d0b..1ea8088967c8 100644
--- a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
+++ b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
@@ -1,4 +1,4 @@
-{ pkgs, nodejs, stdenv, fetchFromGitHub, lib, ... }:
+{ pkgs, nodejs, nodejs-slim, stdenv, fetchFromGitHub, lib, ... }:
 let
   src = fetchFromGitHub {
     owner = "matrix-org";
@@ -8,8 +8,9 @@ let
   };
 
   nodePackages = import ./node-composition.nix {
-    inherit pkgs nodejs;
+    inherit pkgs;
     inherit (stdenv.hostPlatform) system;
+    nodejs = nodejs-slim;
   };
 in
 nodePackages.package.override {
@@ -17,10 +18,19 @@ nodePackages.package.override {
 
   inherit src;
 
-  nativeBuildInputs = [ pkgs.makeWrapper ];
+  nativeBuildInputs = [ pkgs.makeWrapper nodejs ];
+
+  dontStrip = false;
 
   postInstall = ''
-    makeWrapper '${nodejs}/bin/node' "$out/bin/matrix-appservice-slack" \
+    # replace nodejs with nodejs-slim in node_modules
+    NODE=$(basename ${nodejs})
+    NODE_SLIM=$(basename ${nodejs-slim})
+    while read file; do
+      substituteInPlace $file --replace "$NODE" "$NODE_SLIM"
+    done < <(grep -l -R "$NODE" $out/lib )
+
+    makeWrapper '${nodejs-slim}/bin/node' "$out/bin/matrix-appservice-slack" \
     --add-flags "$out/lib/node_modules/matrix-appservice-slack/lib/app.js"
   '';
 
