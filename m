From: "winzlieb" <winzlieb@c3d2.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] web/cypress: fixed binary_state.json to be in opt
Date: Tue, 25 May 2021 18:13:13 +0000
Message-ID: <124406.patch.e85a80f4e0f8@nixpkgs.nixlore.dev>
In-Reply-To: <124406@nixpkgs.nixlore.dev>
References: <124406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124406/commits/e85a80f4e0f8f6ecbb3bf758c96a2fba442c555b
X-GitHub-Login: bastiion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/cypress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
index a4046c37abe4..6932221e17d4 100644
--- a/pkgs/development/web/cypress/default.nix
+++ b/pkgs/development/web/cypress/default.nix
@@ -34,8 +34,8 @@ stdenv.mkDerivation rec {
     # Cypress now verifies version by reading bin/resources/app/package.json
     mkdir -p $out/bin/resources/app
     printf '{"version":"%b"}' $version > $out/bin/resources/app/package.json
-    # Cypress now looks for binary_state.json in bin
-    echo '{"verified": true}' > $out/binary_state.json
+    # Cypress now looks for binary_state.json in opt
+    echo '{"verified": true}' > $out/opt/binary_state.json
     ln -s $out/opt/cypress/Cypress $out/bin/Cypress
 
     runHook postInstall
