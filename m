From: "Erin van der Veen" <erin.vanderveen@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: set emcc cache outside of nix store
Date: Mon, 03 Jul 2023 20:05:32 +0000
Message-ID: <241340.patch.05fa4387331f@nixpkgs.nixlore.dev>
In-Reply-To: <241340@nixpkgs.nixlore.dev>
References: <241340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241340/commits/05fa4387331f380b6132dbd84cca233d64480b14
X-GitHub-Login: ErinvanderVeen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/tree-sitter/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 30adef7ccab1..a36d36139012 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -124,6 +124,8 @@ rustPlatform.buildRustPackage {
   # minifying the JavaScript; passing it allows us to side-step more Node
   # JS dependencies for installation.
   preBuild = lib.optionalString webUISupport ''
+    mkdir -p .emscriptencache
+    export EM_CACHE=$(pwd)/.emscriptencache
     bash ./script/build-wasm --debug
   '';
 
