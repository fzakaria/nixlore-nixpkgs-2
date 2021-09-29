From: "Benjamin Kober" <lammermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cleaned up code
Date: Wed, 29 Sep 2021 10:41:18 +0000
Message-ID: <139876.patch.7ce83b83ed82@nixpkgs.nixlore.dev>
In-Reply-To: <139876@nixpkgs.nixlore.dev>
References: <139876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139876/commits/7ce83b83ed8265001211206d724c138f1c741a76
X-GitHub-Login: lammermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/node-packages/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 0298d35ed44f..db1312b5ccec 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -389,8 +389,7 @@ let
     vega-lite = super.vega-lite.override {
         postInstall = ''
           cd node_modules
-          vega_dependencies=$(ls ${self.vega-cli}/lib/node_modules/vega-cli/node_modules)
-          for dep in $vega_dependencies; do
+          for dep in ${self.vega-cli}/lib/node_modules/vega-cli/node_modules/*; do
             if [[ ! -d $dep ]]; then
               ln -s "${self.vega-cli}/lib/node_modules/vega-cli/node_modules/$dep"
             fi
